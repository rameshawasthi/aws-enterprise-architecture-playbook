from pathlib import Path
import csv
import re

root = Path(__file__).resolve().parents[1]
required = ['README.md','AGENTS.md','ROADMAP.md','PROJECT-STATUS.md','LEARNING-PROGRESS.md',
            'DOMAIN-COVERAGE.md','SECURITY.md','.gitignore','.gitlab-ci.yml',
            'templates/CASE-STUDY.md','templates/ADR.md','terraform/MODULE-CATALOG.md']
assert all((root / n).is_file() for n in required)
with (root / 'ROADMAP.csv').open() as f:
    rows = list(csv.DictReader(f))
ids = [r['id'] for r in rows]
assert len(ids) == len(set(ids)), 'Duplicate case ID'
assert all(re.fullmatch(r'(D[1-5]|X)-[0-9]{3}', i) for i in ids)
assert all(d in ids for r in rows for d in r['dependencies'].split(',') if d != '-')
remaining = {r['id']:set(r['dependencies'].split(','))-{'-'} for r in rows}
while remaining:
    ready = [k for k, d in remaining.items() if not d]
    assert ready, 'Cyclic dependency'
    for k in ready:
        del remaining[k]
    for d in remaining.values():
        d.difference_update(ready)
expected_counts = {1:[13,4,5,5,7], 2:[5,4,6,6,3], 3:[4,5,5,5], 4:[6,6,5], 5:[4,5,7,5]}
expected = {f'{d}.{t}.{s}' for d, ts in expected_counts.items() for t,n in enumerate(ts,1) for s in range(1,n+1)}
found = {s for r in rows for s in r['skills'].split(',') if s != '-'}
assert found == expected, f'Mapping discrepancy: {sorted(expected-found)}'
assert len(list((root/'cases').glob('*/*/README.md'))) == len(rows)
for p in root.rglob('*'):
    if p.is_file():
        assert not re.search(r'\.tfstate($|\.)|\.tfplan($|\.)|\.pem$|\.pdf$',p.name), f'Prohibited file: {p}'
print(f'PASS: {len(rows)} cases, {len(expected)} SAP-C03 skill IDs, dependency graph and scaffold verified.')
