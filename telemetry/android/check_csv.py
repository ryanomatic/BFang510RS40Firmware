"""Inspect a Ride Trace CSV without printing coordinates."""
import collections
import csv
import sys

counts = collections.Counter()
last = {}
gaps = collections.defaultdict(int)
first = {}
with open(sys.argv[1], encoding="utf-8-sig", newline="") as stream:
    for row in csv.DictReader(stream):
        kind = row["event"]
        ns = int(row["elapsed_ns"])
        counts[kind] += 1
        first.setdefault(kind, ns)
        gaps[kind] = max(gaps[kind], ns - last.get(kind, ns))
        last[kind] = ns
        if kind == "END":
            print("Parsed frames, queue drops, malformed frames:", row["x"], row["y"], row["z"])
for kind, count in counts.items():
    print(f"{kind}: {count} rows, {(last[kind]-first[kind])/1e9:.2f} s span, max gap {gaps[kind]/1e6:.1f} ms")
if counts["END"] != 1:
    print("Missing or duplicate END marker")
