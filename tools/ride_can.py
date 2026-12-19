"""Compare Ride Trace CAN IDs, host intervals and byte variability. Excludes GPS."""
import csv
import sys
from collections import Counter, defaultdict
from pathlib import Path
from statistics import median


def read(path):
    groups = defaultdict(list)
    events = Counter()
    end = None
    with open(path, encoding='utf-8-sig', newline='') as stream:
        for row in csv.DictReader(stream):
            kind = row['event']
            events[kind] += 1
            tick = int(row['elapsed_ns'])
            if kind == 'START':
                start = tick
            elif kind == 'CAN':
                key = (row['id_hex'], row['type'], int(row['dlc']))
                groups[key].append(((tick-start)/1e6, bytes.fromhex(row['payload_hex'])))
            elif kind == 'END':
                end = tuple(int(row[k]) for k in ('x','y','z'))
    return groups, events, end, (tick-start)/1e9


def report(paths, stream):
    out = csv.writer(stream, lineterminator="\n")
    out.writerow(['file','id_hex','type','dlc','frames','first_ms','last_ms','median_interval_ms',
                  'max_interval_ms','unique_payloads','unique_values_per_byte','most_frequent_payload_hex'])
    for path in paths:
        groups, events, end, duration = read(path)
        print(Path(path).name,round(duration,2), 's',dict(events),'END',end,'IDs',len(groups),file=sys.stderr)
        for key, rows in sorted(groups.items(), key=lambda item:-len(item[1])):
            gaps = [b[0]-a[0] for a,b in zip(rows,rows[1:])]
            payloads = Counter(data for _,data in rows)
            out.writerow([Path(path).stem,*key,len(rows),round(rows[0][0],2),round(rows[-1][0],2),
                          round(median(gaps),2) if gaps else '',round(max(gaps),2) if gaps else '',
                          len(payloads),' '.join(str(len(set(col))) for col in zip(*payloads)),
                          payloads.most_common(1)[0][0].hex()])


if __name__ == '__main__':
    report(sys.argv[1:],sys.stdout)
