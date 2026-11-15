# Instacart — Data Analyst Simulation

**Simulation, not employed by Instacart. Public data only.**

Role: Data Analyst, Growth / Operations at Instacart.
Stakeholder: Ops Lead.
Request: "What are people actually reordering, and when do they order?"

## Questions
- Q1: Which departments have the highest and lowest reorder rate?
- Q2: What time of day / day of week do orders peak?

## Findings
Q1 Answer: 
- The department with the highest reorder rate is **dairy eggs** with a reorder rate of 67.5%
- The department with the lowest reorder rate is **personal care** with a reorder rate of 33.7%
- If another department had the exact same highest or lowest reorder rate, they'll also be part of the answer.

Q2 Answer: 
- Orders peak on Saturday at 10:00 AM.

## How to run it
1. Download the data from https://www.kaggle.com/datasets/psparks/instacart-market-basket-analysis
2. Create the tables in Postgres with `sql/schema.sql`
3. Load the CSVs with `COPY` — see `sql/load.sql`
4. Run Q1, Q2, then the Weekly Reorder Watchlist VIEW

## Data
- Instacart Market Basket Analysis, Kaggle, anonymised sample of over 3 million orders from more than 200,000 users, 2017 data.
- Used `order_products__train.csv` first, not `__prior`.
- Raw CSVs are not in this repo.

## Limits
- Data is from 2017, anonymised.
- No price or revenue present in the dataset, so no revenue analysis completed.