CREATE TABLE instacart_orders (
  order_id INT PRIMARY KEY,
  user_id INT,
  eval_set TEXT,
  order_number INT,
  order_dow INT,
  order_hour_of_day INT,
  days_since_prior_order NUMERIC
);

CREATE TABLE instacart_products (
  product_id INT PRIMARY KEY,
  product_name TEXT,
  aisle_id INT,
  department_id INT
);

CREATE TABLE instacart_aisles (
  aisle_id INT PRIMARY KEY,
  aisle TEXT
);

CREATE TABLE instacart_departments (
  department_id INT PRIMARY KEY,
  department TEXT
);

CREATE TABLE instacart_order_products_train (
  order_id INT,
  product_id INT,
  add_to_cart_order INT,
  reordered INT
);