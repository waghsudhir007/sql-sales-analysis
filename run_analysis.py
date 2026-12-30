#!/usr/bin/env python3
"""
SQL Sales Analysis — runner
Author: Sudhir Wagh (github.com/waghsudhir007)

Loads data/sales_data.csv (300 sample orders) into an in-memory
SQLite database, runs every query in sql/02_analysis_queries.sql,
prints the results, and writes them to results/results.json.

Uses only the Python standard library (csv, sqlite3, json, pathlib).
Run from the project root:  python3 run_analysis.py
"""

import csv
import json
import sqlite3
from pathlib import Path

ROOT = Path(__file__).resolve().parent
CSV_PATH = ROOT / "data" / "sales_data.csv"
SCHEMA_PATH = ROOT / "sql" / "01_schema.sql"
QUERIES_PATH = ROOT / "sql" / "02_analysis_queries.sql"
OUTPUT_PATH = ROOT / "results" / "results.json"


def load_data(conn: sqlite3.Connection) -> int:
    """Create the sales table and load the CSV into it."""
    conn.executescript(SCHEMA_PATH.read_text(encoding="utf-8"))
    with CSV_PATH.open(newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))
    conn.executemany(
        """
        INSERT INTO sales (order_id, order_date, customer, city, product,
                           category, quantity, unit_price, total_amount)
        VALUES (:order_id, :order_date, :customer, :city, :product,
                :category, :quantity, :unit_price, :total_amount)
        """,
        rows,
    )
    conn.commit()
    return len(rows)


def split_queries(sql_text: str):
    """
    Split the .sql file into (question, query) pairs.
    The business question is the first '-- Q...' comment line
    above each SELECT statement.
    """
    queries = []
    question = "Query"
    buffer = []
    for line in sql_text.splitlines():
        stripped = line.strip()
        if stripped.startswith("-- Q"):
            question = stripped.lstrip("- ").strip()
        if stripped.startswith("--") or not stripped:
            continue
        buffer.append(line)
        if stripped.endswith(";"):
            queries.append((question, "\n".join(buffer)))
            buffer = []
    return queries


def format_table(columns, rows) -> str:
    """Render a simple fixed-width text table."""
    text_rows = [[str(value) for value in row] for row in rows]
    widths = [
        max(len(columns[i]), *(len(r[i]) for r in text_rows)) if text_rows else len(columns[i])
        for i in range(len(columns))
    ]
    header = " | ".join(columns[i].ljust(widths[i]) for i in range(len(columns)))
    divider = "-+-".join("-" * w for w in widths)
    body = [
        " | ".join(row[i].ljust(widths[i]) for i in range(len(columns)))
        for row in text_rows
    ]
    return "\n".join([header, divider, *body])


def main() -> None:
    conn = sqlite3.connect(":memory:")
    loaded = load_data(conn)
    print(f"Loaded {loaded} sample orders from {CSV_PATH.name}\n")

    results = {}
    for question, query in split_queries(QUERIES_PATH.read_text(encoding="utf-8")):
        cursor = conn.execute(query)
        columns = [d[0] for d in cursor.description]
        rows = [list(row) for row in cursor.fetchall()]
        results[question] = {"columns": columns, "rows": rows}
        print(question)
        print(format_table(columns, rows))
        print()

    OUTPUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT_PATH.write_text(
        json.dumps(results, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )
    print(f"Saved all {len(results)} query results to {OUTPUT_PATH.relative_to(ROOT)}")
    conn.close()


if __name__ == "__main__":
    main()
