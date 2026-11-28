"""
Runs every SQL check in checks/ against the SQLite database and reports PASS / FAIL.

Each check is a SELECT that returns the rows that BREAK a rule, so:
    0 rows  -> PASS
    1+ rows -> FAIL (the rows are printed as evidence)
A check whose header says "Known issue: BUG-xxx" is reported as KNOWN instead of FAIL,
so an already-reported bug does not break the build, but a NEW problem does.

Usage:
    python scripts/run_checks.py               # uses toolshop.db, writes results/
    python scripts/run_checks.py --db other.db
Exit code: 0 when there is no new failure, 1 otherwise.
"""
import argparse
import csv
import re
import sqlite3
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def read_header(sql_text):
    first = sql_text.splitlines()[0]
    match = re.match(r"--\s*(DB-\d+)\s*\|\s*(.+)", first)
    check_id, title = (match.group(1), match.group(2).strip()) if match else ("?", first)
    known = re.search(r"Known issue:\s*(BUG-\d+)", sql_text)
    return check_id, title, known.group(1) if known else ""


def run_check(db, path):
    sql = path.read_text(encoding="utf-8")
    check_id, title, known_bug = read_header(sql)
    cursor = db.execute(sql)
    columns = [c[0] for c in cursor.description]
    rows = cursor.fetchall()
    if not rows:
        status = "PASS"
    elif known_bug:
        status = "KNOWN"
    else:
        status = "FAIL"
    return {"id": check_id, "title": title, "status": status, "rows": len(rows),
            "bug": known_bug, "columns": columns, "evidence": rows[:5]}


def write_results(results, out_dir, db_name):
    out_dir.mkdir(exist_ok=True)
    stamp = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M UTC")

    with open(out_dir / "db-check-results.csv", "w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["Check ID", "Rule", "Status", "Rows found", "Bug"])
        for r in results:
            writer.writerow([r["id"], r["title"], r["status"], r["rows"], r["bug"]])

    lines = [f"# Database check results", "", f"Run: {stamp}, database: `{db_name}`", "",
             "| Check | Rule | Status | Rows | Bug |", "|---|---|---|---|---|"]
    for r in results:
        icon = {"PASS": "PASS", "FAIL": "FAIL", "KNOWN": "KNOWN"}[r["status"]]
        lines.append(f"| {r['id']} | {r['title']} | {icon} | {r['rows']} | {r['bug']} |")
    for r in results:
        if r["rows"]:
            lines += ["", f"### {r['id']} evidence (first {len(r['evidence'])} rows)", "",
                      "| " + " | ".join(r["columns"]) + " |",
                      "|" + "---|" * len(r["columns"])]
            lines += ["| " + " | ".join(str(v) for v in row) + " |" for row in r["evidence"]]
    (out_dir / "db-check-results.md").write_text("\n".join(lines) + "\n", encoding="utf-8")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--db", default=str(ROOT / "toolshop.db"))
    parser.add_argument("--out", default=str(ROOT / "results"))
    args = parser.parse_args()

    db_path = Path(args.db)
    if not db_path.exists():
        sys.exit(f"{db_path} not found. Run scripts/load_api_data.py first.")

    with sqlite3.connect(db_path) as db:
        results = [run_check(db, p) for p in sorted((ROOT / "checks").glob("DB-*.sql"))]

    for r in results:
        print(f"{r['status']:<6} {r['id']}  {r['title']}  ({r['rows']} rows{', ' + r['bug'] if r['bug'] else ''})")
        for row in r["evidence"] if r["status"] != "PASS" else []:
            print("         ", row)

    counts = {s: sum(1 for r in results if r["status"] == s) for s in ("PASS", "KNOWN", "FAIL")}
    print(f"\n{len(results)} checks: {counts['PASS']} passed, {counts['KNOWN']} known issues, {counts['FAIL']} new failures")
    write_results(results, Path(args.out), db_path.name)
    sys.exit(1 if counts["FAIL"] else 0)


if __name__ == "__main__":
    main()
