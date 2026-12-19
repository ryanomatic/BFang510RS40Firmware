from ride_can import read
from html import escape
import json
import sys,math,csv
from pathlib import Path
from statistics import median

def timeline(path):
    groups,events,end,duration=read(path)
    data={key[0]:rows for key,rows in groups.items() if key[1]=='T'}
    mode={0:'Off',11:'1',13:'2',21:'3',23:'4',3:'5',6:'Walk?'}
    series=[
        ('Display level', '03106300', 6, lambda b: 6 if b[1]==6 else int(mode[b[1]].replace('Off','0'))),
        ('Current (A)', '02F83201', 3.5, lambda b: int.from_bytes(b[2:4],'little')/100),
        ('Speed (km/h)', '02F83201', 5, lambda b: int.from_bytes(b[:2],'little')/100),
        ('Voltage (V)', '02F83201', 50, lambda b: int.from_bytes(b[4:6],'little')/100),
        ('Torque input (raw)', '02F83200', 2100, lambda b: int.from_bytes(b[4:6],'little')),
        ('Unidentified 3208', '02F83208', 100, lambda b: int.from_bytes(b,'little'))]
    html=['''<!doctype html><meta charset="utf-8"><title>Ride Trace | Capture 01</title>
<style>body{background:#10212b;color:#e5f1f0;font:16px system-ui;margin:4% auto;padding:0 4%;max-width:1120px}h1{font-size:34px}b{color:#6fe3c2}svg{width:100%;font:14px system-ui;fill:#b7ccd6}p{line-height:1.6}circle:hover{fill:white;r:5}</style>
<b>RIDE TRACE &nbsp; / &nbsp; M510 RS</b><h1>Assist selection and pedal loading</h1>
<p>Hover over samples for time and value. The top row shows the inferred five-level display setting. W indicates a possible walk request. Other rows show individual reports without interpolation.</p>
<svg viewBox="0 0 1120 885">''']
    with path.with_suffix('.decoded.csv').open('w',newline='') as f:
        writer=csv.writer(f)
        writer.writerow(['time_s','id_hex','signal','candidate_value'])
        records=[]
        for i,(name,key,high,decode) in enumerate(series):
            rows=data[key]
            values=[decode(b) for _,b in rows]
            low=min([0,0,0,48,700,0][i],math.floor(min(values)))
            high=max(high,math.ceil(max(values)))
            top=25+i*140
            color=['#67dacf','#ffb568','#9ce588','#a4c7ff','#e699ea','#8edbad'][i]
            html.append(f'<text x="0" y="{top+35}">{name}</text><text x="0" y="{top+58}">{median(b[0]-a[0] for a,b in zip(rows,rows[1:])):.0f} ms median</text>')
            for v in (low,high):
                y=top+100*(high-v)/(high-low)
                label='W' if i==0 and v==6 else v
                html.append(f'<text x="182" y="{y+5}" text-anchor="end">{label}</text><path d="M192 {y}H1100" stroke="#37505a"/>')
            for t,b in rows:
                v=decode(b)
                label=mode[b[1]] if i==0 else v
                x=192+908*t/1000/duration
                y=top+100*(high-v)/(high-low)
                records.append((round(t/1000,5),key,name,label))
                html.append(f'<circle cx="{x:.2f}" cy="{y:.2f}" r="{3 if i==4 else 1.8}" fill="{color}"><title>{t/1000:.2f} s | {label}</title></circle>')
        writer.writerows(sorted(records))
    for t in range(0,int(duration),max(1,math.ceil(duration/120))*10):
        x=192+908*t/duration
        html.append(f'<path d="M{x} 18V840" stroke="#ffffff22"/><text x="{x}" y="862">{t}s</text>')
    html.append('''</svg><p>Provisional interpretations based on observed payloads and <a style="color:#6fe3c2" href="https://github.com/OpenSourceEBike/Bafang_M500_M600/blob/main/CANBUS/readme.md">related Bafang protocol notes</a>. Raw torque input is uncalibrated. Host timestamps include USB buffering. Do not infer pedal latency or a mode power ranking from these samples.</p>''')
    metadata = path.with_suffix('.json')
    if metadata.exists():
        label = json.loads(metadata.read_text()).get('firmware')
        if label:
            html[0] = html[0].replace('Capture 01', escape(label)).replace('<h1>', '<p>Firmware: ' + escape(label) + '</p><h1>')
    path.with_suffix('.html').write_text(''.join(html),encoding='utf8')

if __name__=='__main__':
    timeline(Path(sys.argv[1]))
