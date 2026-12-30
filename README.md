# SQL Sales Analysis

A hands-on SQL practice project that answers real business questions from a
sales dataset — which categories and cities earn the most, who the best
customers are, and how revenue moves month to month.

**Author:** Sudhir Wagh — [GitHub](https://github.com/waghsudhir007) ·
[Portfolio](https://waghsudhir007.github.io/) ·
waghsudhir007@gmail.com

> **Honest note on the data:** this is a **sample/practice dataset** of
> 300 orders that I use to learn and demonstrate SQL. It is not data from a
> real company or client. Every number below is computed from the CSV in
> this repo, and you can reproduce all of them with one command.

## Key findings

| Metric | Result |
| --- | --- |
| Total orders | 300 |
| Total revenue | ₹98,00,244 |
| Average order value (AOV) | ₹32,667.48 |
| Units sold | 914 |
| Top category | Electronics — ₹71,96,500 (**73.43%** of revenue, 97 orders) |
| Second category | Furniture — ₹24,99,000 (25.50%, 84 orders) |
| Top city by revenue | Nagpur — ₹22,50,221 (22.96%, 60 orders) |
| Highest AOV city | Mumbai — ₹42,072.12 per order (52 orders) |
| Most orders, lowest AOV | Nandurbar — 64 orders, AOV ₹23,685.41 |
| Top product | Laptop — ₹48,40,000 (49.39% of revenue, 88 units, 26 orders) |
| Best month | December 2026 — ₹10,87,348 (26 orders) |
| Weakest month | January 2026 — ₹4,97,955 (21 orders) |
| Customers | 60 total — 57 repeat buyers, 3 one-time buyers |
| Top customer | Customer 43 — ₹6,33,600 across 13 orders |
| Biggest single orders | ₹2,75,000 (5 laptops), seen 8 times |

**What this tells us:** revenue is heavily concentrated — Electronics alone
is almost three-quarters of sales, and one product (Laptop) is nearly half.
Home (₹57,884) and Stationery (₹46,860) together are barely 1% of revenue
despite 119 combined orders, so they add order volume, not income. Cities
tell two different stories: Nagpur leads on total revenue, Mumbai on order
value, and Nandurbar places the most orders but the smallest ones.

Full result tables for every query: [`results/key-findings.md`](results/key-findings.md)

## Business questions answered

Each query in [`sql/02_analysis_queries.sql`](sql/02_analysis_queries.sql)
starts with the question it answers:

1. How big is the business overall? (orders, revenue, AOV, units)
2. Which category earns the most, and what share of revenue is it?
3. What are the top 5 products by revenue?
4. Which city brings in the most revenue?
5. How does revenue move month by month?
6. What do our biggest single orders look like? (above ₹50,000)
7. Orders per category, and what is a typical order worth there?
8. Who are our top 5 customers by total spend? (`HAVING`)
9. How many customers are repeat buyers vs one-time buyers? (`CASE` + subquery)
10. In which city is the average order worth the most?

## Dataset

[`data/sales_data.csv`](data/sales_data.csv) — 300 sample orders,
1 Jan 2026 to 28 Dec 2026, across 5 cities (Mumbai, Pune, Nagpur, Nashik,
Nandurbar), 4 categories and 8 products.

| Column | Meaning |
| --- | --- |
| `order_id` | Unique order number (1–300) |
| `order_date` | Order date, `YYYY-MM-DD` |
| `customer` | Sample customer label (Customer 1–60) |
| `city` | City the order came from |
| `product` | Product ordered |
| `category` | Electronics / Furniture / Home / Stationery |
| `quantity` | Units in the order |
| `unit_price` | Price per unit (INR) |
| `total_amount` | `quantity × unit_price` (INR) |

Table definition: [`sql/01_schema.sql`](sql/01_schema.sql)

## How to run

No installation needed — Python 3 standard library only:

```bash
python3 run_analysis.py
```

This loads the CSV into an in-memory SQLite database, runs all 10 queries,
prints the results, and writes them to `results/results.json`.

You can also open the CSV in any SQL tool (SQLite, MySQL, PostgreSQL —
the queries use standard `SELECT / WHERE / GROUP BY / HAVING / ORDER BY /
LIMIT`, plus `substr()` for the month, which is `LEFT(order_date, 7)` in
MySQL or `TO_CHAR(order_date, 'YYYY-MM')` in PostgreSQL).

## Project structure

```
sql-sales-analysis/
├── README.md
├── run_analysis.py              # loads CSV, runs queries, saves results
├── data/
│   └── sales_data.csv           # 300 sample orders
├── sql/
│   ├── 01_schema.sql            # CREATE TABLE
│   └── 02_analysis_queries.sql  # 10 commented business queries
└── results/
    ├── key-findings.md          # result tables from the actual run
    └── results.json             # machine-readable output
```

## Skills demonstrated

- SQL aggregation: `COUNT`, `SUM`, `AVG` with `GROUP BY` and `ORDER BY`
- Filtering groups with `HAVING`, rows with `WHERE`
- Revenue-share calculation with a scalar subquery
- Customer segmentation with `CASE` inside a subquery
- Date handling for monthly trends
- Python (standard library): `csv`, `sqlite3`, `json` to run and export analysis

## Related project

The same data, visualised: [Sales Performance Dashboard](https://github.com/waghsudhir007/sales-performance-dashboard)
— KPIs, charts and filters, with the Power BI build documented step by step.
