"""Load the CSV files into SQLite, run every query and save the results."""
import csv
import sqlite3
from pathlib import Path

HERE = Path(__file__).parent


def load():
    db = sqlite3.connect(":memory:")
    db.executescript((HERE / "schema.sql").read_text())
    for table in ("vendors", "contracts", "invoices"):
        with open(HERE / "data" / f"{table}.csv", newline="") as f:
            header, *rows = csv.reader(f)
        marks = ",".join("?" * len(header))
        db.executemany(f"INSERT INTO {table} ({','.join(header)}) VALUES ({marks})", rows)
    return db


def run(db, name):
    cursor = db.execute((HERE / "queries" / f"{name}.sql").read_text())
    return [c[0] for c in cursor.description], cursor.fetchall()


if __name__ == "__main__":
    database = load()
    (HERE / "results").mkdir(exist_ok=True)
    for path in sorted((HERE / "queries").glob("*.sql")):
        columns, rows = run(database, path.stem)
        with open(HERE / "results" / f"{path.stem}.csv", "w", newline="") as f:
            writer = csv.writer(f)
            writer.writerow(columns)
            writer.writerows(rows)
        print(f"\n{path.stem} ({len(rows)} rows)")
        print(" | ".join(columns))
        for row in rows:
            print(" | ".join(str(value) for value in row))
