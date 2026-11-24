import csv, sys
a = {r['case']: r for r in csv.DictReader(open(sys.argv[1]))}
b = {r['case']: r for r in csv.DictReader(open(sys.argv[2]))}
for k in sorted(a):
    pa, pb = a[k], b.get(k, {})
    print(f"{k:45s} {pa['status']:16s}{pa['down']:22s} -> {pb.get('status',''):16s}{pb.get('down',''):22s} {pb.get('detail','')[:60]}")
