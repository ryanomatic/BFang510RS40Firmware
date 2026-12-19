"""Receive-only classic SLCAN logger. Requires pyserial and confirmed silent mode support."""
import argparse
from collections import Counter
import csv
from time import monotonic_ns, sleep


def command(port, code, ack=b"\r"):
    port.write(code + b'\r')
    if port.read(len(ack)) != ack:
        raise RuntimeError(f'No acknowledgement for {code!r}. Stopping without active mode.')


def parse(line):
    if not line or line[0] not in 'tTrR':
        raise ValueError(line)
    width = 8 if line[0].isupper() else 3
    ident = line[1:1+width]
    dlc = int(line[1+width:2+width], 16)
    data = line[2+width:]
    size = 0 if line[0] in 'rR' else dlc*2
    if dlc > 8 or len(data) not in (size,size+4) or int(ident,16) >= 1 << (29 if width == 8 else 11):
        raise ValueError(line)
    bytes.fromhex(data)
    return line[0], ident, dlc, data[:size], data[size:]


def capture(port, stream, seconds, bitrate, *, rh02=False):
    writer = csv.writer(stream)
    writer.writerow(['host_elapsed_ns','type','can_id_hex','dlc','payload_hex','adapter_time_hex'])
    counts = Counter()
    ack = b'\r'
    if rh02:
        # SLCAN 100 resets feedback on close and sends no legacy ACK.
        port.write(b'C\r')
        sleep(.05)
        port.reset_input_buffer()
        ack = b'#\r'
        command(port, b'MF', ack)
    else:
        command(port,b'C')
    try:
        command(port,{125000:b'S4',250000:b'S5',500000:b'S6'}[bitrate], ack)
        # Elmue SLCAN 2.5 uses L for bus load reports, OS for silent open.
        command(port, b'OS' if rh02 else b'L', ack)
        start = monotonic_ns()
        pending = bytearray()
        while monotonic_ns()-start < seconds*10**9:
            chunk = port.read(max(1,min(port.in_waiting,4096)))
            now = monotonic_ns()-start
            pending.extend(chunk)
            if b'\x07' in pending:
                raise RuntimeError('Adapter reported an error')
            while b'\r' in pending:
                raw, _, pending = pending.partition(b'\r')
                if raw:
                    row = parse(raw.decode('ascii'))
                    counts[row[1]] += 1
                    writer.writerow([now,*row])
            if len(pending)>32:
                raise ValueError('Unexpected adapter response')
    finally:
        port.write(b'C\r')
    return counts


if __name__ == '__main__':
    import serial
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--rh02', action='store_true', help='RH02 Elite running Elmue SLCAN 2.5 only')
    parser.add_argument('port')
    parser.add_argument('output')
    parser.add_argument('--bitrate',type=int,choices=(125000,250000,500000),required=True)
    parser.add_argument('--seconds', type=int, default=60)
    args = parser.parse_args()
    with open(args.output,'x',newline='') as stream, serial.Serial(args.port,115200,timeout=.2) as port:
        sleep(2)
        port.reset_input_buffer()
        counts = capture(port,stream,args.seconds,args.bitrate,rh02=args.rh02)
        print('Frames per ID',counts.most_common())
        if not counts:
            raise SystemExit('No frames received. Check adapter mode and bitrate.')
