-- Q1: Which departments have the highest and lowest reorder rate?
WITH dept_reorders AS (
  SELECT
    d.department,
    COUNT(*) AS total_items,
    SUM(op.reordered) AS reordered_items
  FROM instacart_order_products_train op
  JOIN instacart_products p ON op.product_id = p.product_id
  JOIN instacart_departments d ON p.department_id = d.department_id
  GROUP BY d.department
)
SELECT
  department,
  total_items,
  reordered_items,
  ROUND(100.0 * reordered_items / total_items, 1) AS reorder_rate_pct
FROM dept_reorders
ORDER BY reorder_rate_pct DESC;

-- Answer: 
-- The department with the highest reorder rate is **dairy eggs** with a reorder rate of 67.5%
-- The department with the lowest reorder rate is **personal care** with a reorder rate of 33.7%
-- If another department had the exact same highest or lowest reorder rate, they'll also be part of the answer.

-- Q2: What time of day / day of week do orders peak?

-- By day of week: 0 = Saturday in this dataset
SELECT order_dow, COUNT(*) AS how_many_orders
FROM instacart_orders
GROUP BY order_dow
ORDER BY order_dow;

-- By hour of day: 0-23
SELECT order_hour_of_day, COUNT(*) AS how_many_orders
FROM instacart_orders
GROUP BY order_hour_of_day
ORDER BY how_many_orders DESC;

-- Answer: Orders peak on Saturday at 10:00 AM.

-- Initiative: Weekly Reorder Watchlist VIEW
CREATE OR REPLACE VIEW weekly_reorder_watchlist AS
WITH dept_reorders AS (
  SELECT
    d.department,
    COUNT(*) AS total_items,
    SUM(op.reordered) AS reordered_items,
    ROUND(100.0 * SUM(op.reordered) / COUNT(*), 1) AS reorder_rate_pct
  FROM instacart_order_products_train op
  JOIN instacart_products p ON op.product_id = p.product_id
  JOIN instacart_departments d ON p.department_id = d.department_id
  GROUP BY d.department
),
overall AS (
  SELECT ROUND(100.0 * SUM(reordered_items) / SUM(total_items), 1) AS overall_rate
  FROM dept_reorders
)
SELECT
  d.department,
  d.reorder_rate_pct,
  o.overall_rate,
  d.reorder_rate_pct - o.overall_rate AS diff_from_overall
FROM dept_reorders d, overall o
WHERE d.reorder_rate_pct < o.overall_rate
ORDER BY d.reorder_rate_pct ASC;

SELECT *
FROM weekly_reorder_watchlist