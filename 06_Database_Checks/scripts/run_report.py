"""
Prints the reporting queries in reports/ as simple tables.
Usage: python scripts/run_report.py
"""
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

with sqlite3.connect(ROOT / "toolshop.db") as db:
    for path in sorted((ROOT / "reports").glob("*.sql")):
        cursor = db.execute(path.read_text(encoding="utf-8"))
        columns = [c[0] for c in cursor.description]
        rows = cursor.fetchall()
        widths = [max(len(str(x)) for x in [col] + [r[i] for r in rows]) for i, col in enumerate(columns)]
        print(f"\n== {path.stem} ==")
        print("  ".join(c.ljust(w) for c, w in zip(columns, widths)))
        print("  ".join("-" * w for w in widths))
        for row in rows:
            print("  ".join(str(v).ljust(w) for v, w in zip(row, widths)))
