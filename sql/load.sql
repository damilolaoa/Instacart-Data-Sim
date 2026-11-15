COPY instacart_aisles FROM '/Users/loles/Documents/Data Analytics/project-one-instacart/archive/aisles.csv' CSV HEADER;
COPY instacart_departments FROM '/Users/loles/Documents/Data Analytics/project-one-instacart/archive/departments.csv' CSV HEADER;
COPY instacart_products FROM '/Users/loles/Documents/Data Analytics/project-one-instacart/archive/products.csv' CSV HEADER;
COPY instacart_orders FROM '/Users/loles/Documents/Data Analytics/project-one-instacart/archive/orders.csv' CSV HEADER;
COPY instacart_order_products_train FROM '/Users/loles/Documents/Data Analytics/project-one-instacart/archive/order_products__train.csv' CSV HEADER;

-- Check the load worked:

SELECT COUNT(*) FROM instacart_orders;
SELECT COUNT(*) FROM instacart_order_products_train;
SELECT COUNT(*) FROM instacart_products;
SELECT COUNT(*) FROM instacart_order_products_train;