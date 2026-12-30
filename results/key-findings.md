# Key Findings — SQL Sales Analysis

Generated from an actual run of `python3 run_analysis.py` against
`data/sales_data.csv` (300 sample orders, Jan–Dec 2026).
Raw machine-readable output: [`results.json`](results.json).

## Q1. How big is the business overall?

| total_orders | total_revenue_inr | avg_order_value_inr | total_units_sold |
|---|---|---|---|
| 300 | 9,800,244 | 32,667.48 | 914 |

## Q2. Which category earns the most, and what share of revenue is it?

| category | orders | revenue_inr | revenue_share_pct |
|---|---|---|---|
| Electronics | 97 | 7,196,500 | 73.43 |
| Furniture | 84 | 2,499,000 | 25.50 |
| Home | 39 | 57,884 | 0.59 |
| Stationery | 80 | 46,860 | 0.48 |

## Q3. What are the top 5 products by revenue?

| product | category | units_sold | orders | revenue_inr |
|---|---|---|---|---|
| Laptop | Electronics | 88 | 26 | 4,840,000 |
| Mobile Phone | Electronics | 118 | 40 | 2,124,000 |
| Desk | Furniture | 119 | 38 | 1,428,000 |
| Office Chair | Furniture | 126 | 46 | 1,071,000 |
| Headphones | Electronics | 93 | 31 | 232,500 |

## Q4. Which city brings in the most revenue?

| city | orders | revenue_inr |
|---|---|---|
| Nagpur | 60 | 2,250,221 |
| Mumbai | 52 | 2,187,750 |
| Nashik | 63 | 2,060,323 |
| Pune | 61 | 1,786,084 |
| Nandurbar | 64 | 1,515,866 |

## Q5. How does revenue move month by month?

| month | orders | revenue_inr |
|---|---|---|
| 2026-01 | 21 | 497,955 |
| 2026-02 | 31 | 876,702 |
| 2026-03 | 19 | 498,355 |
| 2026-04 | 28 | 1,040,135 |
| 2026-05 | 22 | 1,044,822 |
| 2026-06 | 17 | 764,943 |
| 2026-07 | 34 | 894,899 |
| 2026-08 | 25 | 528,289 |
| 2026-09 | 25 | 1,032,949 |
| 2026-10 | 20 | 629,295 |
| 2026-11 | 32 | 904,552 |
| 2026-12 | 26 | 1,087,348 |

## Q6. What do our biggest single orders look like?

| order_id | order_date | customer | city | product | quantity | order_value_inr |
|---|---|---|---|---|---|---|
| 30 | 2026-06-16 | Customer 2 | Pune | Laptop | 5 | 275,000 |
| 57 | 2026-02-14 | Customer 43 | Nandurbar | Laptop | 5 | 275,000 |
| 64 | 2026-05-22 | Customer 7 | Mumbai | Laptop | 5 | 275,000 |
| 138 | 2026-04-03 | Customer 16 | Nagpur | Laptop | 5 | 275,000 |
| 156 | 2026-12-04 | Customer 49 | Mumbai | Laptop | 5 | 275,000 |
| 175 | 2026-08-14 | Customer 4 | Mumbai | Laptop | 5 | 275,000 |
| 251 | 2026-09-18 | Customer 22 | Pune | Laptop | 5 | 275,000 |
| 257 | 2026-11-27 | Customer 45 | Nashik | Laptop | 5 | 275,000 |
| 50 | 2026-05-26 | Customer 51 | Nagpur | Laptop | 4 | 220,000 |
| 113 | 2026-06-22 | Customer 44 | Nagpur | Laptop | 4 | 220,000 |

## Q7. Orders per category, and what is a typical order worth there?

| category | orders | avg_order_value_inr | units_sold |
|---|---|---|---|
| Electronics | 97 | 74,190.72 | 299 |
| Furniture | 84 | 29,750.00 | 245 |
| Stationery | 80 | 585.75 | 254 |
| Home | 39 | 1,484.21 | 116 |

## Q8. Who are our top 5 customers by total spend?

| customer | orders | total_spend_inr |
|---|---|---|
| Customer 43 | 13 | 633,600 |
| Customer 49 | 7 | 613,100 |
| Customer 51 | 6 | 471,250 |
| Customer 30 | 8 | 419,097 |
| Customer 16 | 11 | 408,455 |

## Q9. How many customers are repeat buyers vs one-time buyers?

| customer_type | customers |
|---|---|
| Repeat customer | 57 |
| One-time customer | 3 |

## Q10. In which city is the average order worth the most?

| city | orders | avg_order_value_inr | revenue_inr |
|---|---|---|---|
| Mumbai | 52 | 42,072.12 | 2,187,750 |
| Nagpur | 60 | 37,503.68 | 2,250,221 |
| Nashik | 63 | 32,703.54 | 2,060,323 |
| Pune | 61 | 29,280.07 | 1,786,084 |
| Nandurbar | 64 | 23,685.41 | 1,515,866 |
