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
-- The department with the highest order is diary eggs with a reorder rate of 67.5%
-- The department with the lowest order is personal care with a reorder rate of 33.7%
-- If another department had the exact same highest or lowest reorder rate, they'll also be part of the answer.

-- Q2: What time of day / day of week do orders peak?
-- SELECT 
--     order_number, 
--     order_hour_of_day,
--     order_dow
--     COUNT(order_number) AS order_ct
-- FROM instacart_orders io
-- ORDER BY order_number

-- Initiative: Weekly Reorder Watchlist VIEW
-- To be added.