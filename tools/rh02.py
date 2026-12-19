"""USB detection and silent logging for Jhoinrch RH02 Elite."""
import argparse
from datetime import datetime
from pathlib import Path
import time

import serial
from serial.tools.list_ports import comports
from log_can import capture


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true', help='USB identity only')
    parser.add_argument('--seconds', type=int, default=60)
    args = parser.parse_args()
    if args.seconds < 1:
        parser.error('Duration must be positive')
    matches = [p.device for p in comports() if (p.vid,p.pid)==(0x16d0,0x117e)]
    if len(matches) != 1:
        raise SystemExit(f'Expected one RH02 USB serial device. Found {matches}')
    print('USB port',matches[0])
    with serial.Serial(matches[0],115200,timeout=.5,write_timeout=1) as port:
        time.sleep(1)
        port.reset_input_buffer()
        port.write(b'V\r')
        info = port.read_until(b'\r',1024).decode('ascii').strip()
        print(info)
        if not all(field in info.split('\t') for field in
                   ('+Board: Jhoinrch','MCU: STM32G431','Slcan: 100')):
            raise SystemExit('Unexpected firmware. No CAN session requested.')
        if args.check:
            return
        dest = Path.cwd() / datetime.now().strftime('RH02_%Y%m%d_%H%M%S.csv')
        print('Requesting silent capture at 250 kbit/s for',args.seconds,'seconds.')
        print('Saving to',dest)
        with dest.open('x',newline='',buffering=1) as stream:
            try:
                counts = capture(port,stream,args.seconds,250000,rh02=True)
            except KeyboardInterrupt:
                print('Stopped. Partial recording saved.')
                return
        print('Frames per ID',counts.most_common())
        if not counts:
            raise SystemExit('No CAN frames received. Check bus activity, wiring and bitrate.')


if __name__ == '__main__':
    main()
