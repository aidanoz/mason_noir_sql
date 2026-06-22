# Maison Noir Fragrance Co. — SQL Analysis Project

A end-to-end SQL project analysing the sales, profit, and return performance of a fictional fragrance retailer across 2024. Built using **SQLite**, progressing from basic queries through to window functions.

---

## Project Structure

```
fragrance_db/
│
├── schema.sql        # Table definitions
├── seed_data.sql     # Realistic fictional data (2024 full year)
├── queries.sql       # 15 analytical queries, beginner → advanced
├── maison_noir.db    # SQLite database (ready to query)
└── README.md
```

---

## The Business Scenario

**Maison Noir Fragrance Co.** sells luxury fragrances across four product categories:

| Category | Description |
|---|---|
| Eau de Parfum | Core high-margin line |
| Cologne | Lighter scents — spike in summer (Q2) |
| Candle | New line launched Q3 2024 — underperforms |
| Diffuser | High return rate affects net profit |

Sales span four regions: **UK, Europe, North America, and Middle East**.

The data tells a story — EDP dominates profit, the candle launch struggles, diffusers get returned frequently, and the Middle East emerges as a surprise growth market.

---

## Database Schema

```
customers     — customer_id, name, city, country
products      — product_id, name, category, cost_price, sale_price
orders        — order_id, customer_id, order_date, region
order_items   — item_id, order_id, product_id, quantity
returns       — return_id, order_id, product_id, quantity, reason
```

---

## Getting Started

### Option 1: Use the pre-built database
```bash
# Open the database directly in Python
python3
>>> import sqlite3
>>> db = sqlite3.connect("maison_noir.db")
>>> cur = db.cursor()
>>> cur.execute("SELECT * FROM products")
>>> cur.fetchall()
```

### Option 2: Build from scratch
```bash
python3 - <<EOF
import sqlite3
db = sqlite3.connect("maison_noir.db")
with open("schema.sql") as f: db.executescript(f.read())
with open("seed_data.sql") as f: db.executescript(f.read())
db.commit()
print("Database built.")
EOF
```

### Option 3: Use DB Browser for SQLite (recommended for beginners)
Download [DB Browser for SQLite](https://sqlitebrowser.org/) — free GUI tool, open `maison_noir.db` and run queries directly.

---

## Query Progression

### Beginner
| # | Question |
|---|---|
| Q1 | What products do we sell and what are their prices? |
| Q2 | Which customers are based in the UK? |
| Q3 | What is the total quantity sold per product? |
| Q4 | What is the gross revenue per product (before returns)? |
| Q5 | How many orders came from each region? |
| Q6 | Which customers have placed more than one order? |

### Intermediate
| # | Question |
|---|---|
| Q7 | What is the profit margin per product category? |
| Q8 | What is the actual profit per product after returns? (CTE) |
| Q9 | What is the monthly revenue trend across 2024? |
| Q10 | How did candle sales compare to other categories by quarter? |
| Q11 | Which region generates the most net profit? (CTE) |
| Q12 | Who are the top 5 customers by total spend? |

### Advanced
| # | Question |
|---|---|
| Q13 | Running total of revenue across 2024 (window function) |
| Q14 | Rank products by net profit within each category (PARTITION BY) |
| Q15 | Month-on-month revenue growth rate (LAG) |

---

## Key Findings

- **Eau de Parfum** is the most profitable category by a significant margin, led by *Oud Mystere* (£2,520 net profit)
- **Cologne** sales spike noticeably in Q2 (April–June) — seasonal demand
- **Candles** launched in Q3 but underperformed; lower margins and weaker demand
- **Diffusers** have the highest return rate — "Not as described" is the most common reason
- **Middle East** is the highest-profit region despite fewer orders — driven by premium EDP purchases

---

## Tools Used

- SQLite 3
- DB Browser for SQLite (optional GUI)
- Python `sqlite3` module (for setup)

---

## Skills Demonstrated

- Table design and relational database structure
- JOIN across multiple tables
- Aggregation with GROUP BY and HAVING
- CTEs (Common Table Expressions)
- Subqueries
- Window functions: `SUM() OVER`, `RANK() OVER`, `LAG()`
- Date manipulation with `STRFTIME`
- COALESCE for handling NULLs
