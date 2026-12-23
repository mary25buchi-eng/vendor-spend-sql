# Vendor Spend Analysis in SQL

SQL queries that show where vendor money goes and find control problems in a year of invoices.

## What the sample shows

| Question | Finding |
|---|---|
| Who gets the most? | Two critical vendors take 25.3% of spend |
| Any possible duplicates? | 3 invoices, worth $56,667.91 |
| Anyone over contract? | 2 vendors, by $41,392.08 in total |
| Anything unapproved? | 4 invoices, worth $24,641.67 |
| Contracts ending within 90 days? | 2, including a critical vendor that renews automatically |

The most urgent items are the duplicates, because the money may be recoverable, and the critical vendor's automatic renewal, because the chance to renegotiate ends soon.

## Contents

| Path | Purpose |
|---|---|
| `schema.sql` | Tables |
| `queries/` | Six queries, each answering one question |
| `data/` | 25 vendors, 25 contracts and 303 invoices |
| `results/` | Output of each query |

The queries use joins, common table expressions, window functions, conditional sums and a self-join.

## Run it

Python 3 only, with no packages to install. The queries run in SQLite.

```
python run_analysis.py
python test_queries.py
```

`test_queries.py` confirms that the queries find the problems placed in the data and nothing else. `make_data.py` recreates the data.

## Limits

A duplicate is flagged only if the vendor, amount and cleaned invoice number all match. Someone must still confirm each one before asking for money back.

## About this project

This is a portfolio sample, not client or employer work. The vendors and invoices are invented, and the problems were added on purpose. Prepared with AI assistance.

## Author

Mary Odere, CFA charterholder, ACCA member, MBA
