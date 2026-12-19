"""Compare local Ride Trace CSVs. Example: python tools/compare_rides.py a.csv b.csv --label Alpha --label Beta"""
import argparse
import csv
import json
import struct
import sys
from collections import Counter, defaultdict
from pathlib import Path
from statistics import mean

MODES = {0: 'off', 11: '1', 13: '2', 21: '3', 23: '4', 3: '5', 6: 'walk?'}
HEADER = ['ride', 'firmware', 'quality', 'mode', 'frames', 'samples', 'mean_A',
          'peak_A', 'min_V', 'peak_kmh', 'torque_samples', 'peak_raw']


def compare(path, label=None):
    meta = path.with_suffix('.json')
    if not label and meta.exists():
        label = json.loads(meta.read_text(encoding='utf-8')).get('firmware')
    label = label or 'unlabeled'
    events = Counter()
    power, torque = defaultdict(list), defaultdict(list)
    mode, seen, end = 'unknown', None, None
    invalid = 0
    with path.open(encoding='utf-8-sig', newline='') as f:
        for row in csv.DictReader(f):
            kind = row['event']
            events[kind] += 1
            if kind in ('OPEN', 'DISCONNECT', 'START'):
                seen = None
            if kind == 'END':
                end = tuple(int(row[k]) for k in ('x','y','z'))
            if kind != 'CAN' or row['type'] != 'T':
                continue
            key = row['id_hex'].upper()
            size = {'02F83206':4, '02F83201':8, '02F83200':8}.get(key)
            if not size:
                continue
            t = int(row['elapsed_ns'])
            data = bytes.fromhex(row['payload_hex'])
            if len(data) != size or int(row['dlc']) != size:
                invalid += 1
                continue
            if key == '02F83206':
                seen, mode = t, MODES.get(data[0], f'raw-{data[0]:02X}')
                continue
            # Require a controller echo within 3 nominal report periods.
            level = mode if seen is not None and 0 <= t-seen <= 300_000_000 else 'unknown'
            if key == '02F83201':
                power[level].append(struct.unpack_from('<HHH', data))
            else:
                torque[level].append(int.from_bytes(data[4:6], 'little'))
    flags = []
    if events['START'] != 1 or events['END'] != 1:
        flags.append('partial')
    if end and end != (events['CAN'],0,0):
        flags.append('count/drop/parser')
    if invalid or events['DISCONNECT']:
        flags.append('bad-size/disconnect')
    if not power:
        flags.append('no-speed-current')
    for level in sorted(set(power) | set(torque) or {'unknown'}):
        p, q = power[level], torque[level]
        stats = ['']*4
        if p:
            speed, current, volts = zip(*p)
            stats = [round(x/100,3) for x in (mean(current),max(current),min(volts),max(speed))]
        yield [path.stem, label, '+'.join(flags) or 'clean', level, events['CAN'],
               len(p), *stats, len(q), max(q,default='')]


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument('logs', nargs='+', type=Path)
    cli.add_argument('--label', action='append', help='Repeat once per file to override sibling JSON firmware labels')
    args = cli.parse_args()
    if args.label and len(args.label) != len(args.logs):
        cli.error('Supply exactly one --label per file or omit all labels')
    print('Provisional five-level mapping and signal scaling. Frames and quality are ride totals. '
          'Means include idle. Current (~250 ms) and raw torque (~2 s) are too sparse for pedal '
          'latency or cutout timing. Only compare matched loads and routes.', file=sys.stderr)
    out = csv.writer(sys.stdout, lineterminator='\n')
    out.writerow(HEADER)
    for path, label in zip(args.logs, args.label or [None]*len(args.logs)):
        try:
            out.writerows(compare(path, label))
        except (KeyError, OSError, ValueError) as exc:
            cli.error(f'{path} is not a readable Ride Trace log ({exc})')


if __name__ == '__main__':
    main()
