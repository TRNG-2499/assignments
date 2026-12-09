-- sql/OPTIONAL_ACTIVITIES/sql_assignment_19/dql_exercise_aggregate_002.sql
-- 1
DROP VIEW IF EXISTS metadata;

CREATE OR REPLACE VIEW metadata AS
SELECT Product.product_name, Product.unit_cost,
Product.unit_price,
(Product.unit_price - Product.unit_cost)
AS per_unit_margin
FROM Product;

SELECT * FROM metadata;

-- 2
SELECT Category.category_name, SUM(Product.unit_cost)
FROM Category
JOIN Product ON Category.category_id=Product.category_id
GROUP BY Category.category_name;

-- 3
DROP VIEW IF EXISTS prod_grp;
CREATE OR REPLACE VIEW prod_grp AS
SELECT Product.product_name as prod_name,
((Product.unit_price - Product.unit_cost) * Product.stock_quantity)
AS grp
FROM Product;

SELECT * FROM prod_grp;

-- 4
DROP VIEW IF EXISTS avg_prod_grp;
CREATE OR REPLACE VIEW avg_prod_grp AS
SELECT AVG(prod_grp.grp) FROM prod_grp;

SELECT * FROM avg_prod_grp;

-- 5
DROP VIEW IF EXISTS pupm;
CREATE OR REPLACE VIEW pupm AS
SELECT Product.product_name,
(Product.unit_price - Product.unit_cost) AS margin
FROM Product;

SELECT Product.product_name FROM Product
JOIN pupm ON Product.product_name=pupm.product_name
WHERE pupm.margin > (
    SELECT * FROM avg_prod_grp
);

-- 6
SELECT Product.product_name,
SUM(Sale.quantity_sold) AS total_units_sold,
SUM(Product.unit_cost) AS total_cost,
prod_grp.grp FROM Product
JOIN prod_grp ON Product.product_name=prod_grp.prod_name
JOIN Sale on Product.product_id=Sale.product_id
GROUP BY Product.product_name, prod_grp.grp;

-- 7
-- Total profit by product
DROP VIEW IF EXISTS prod_sale_profit;
CREATE OR REPLACE VIEW prod_sale_profit AS
SELECT Product.product_name,
((Product.unit_price - Product.unit_cost) * Sale.quantity_sold)
AS total_product_profit FROM Product
JOIN Sale ON Product.product_id=Sale.product_id;

SELECT * FROM prod_sale_profit
ORDER BY prod_sale_profit.total_product_profit DESC
LIMIT 3;

-- 8
SELECT Product.product_name, MAX(LENGTH(Product.product_name)) as len FROM Product
GROUP BY Product.product_name ORDER BY len DESC LIMIT 1;

-- 9
SELECT Product.product_name, MAX(LENGTH(Product.product_name)) as len FROM Product
GROUP BY Product.product_name ORDER BY len ASC LIMIT 1;

-- 10
SELECT Product.product_name FROM Product
WHERE Product.product_name LIKE '% %';


-- 11
SELECT Product.product_name FROM Product
WHERE Product.product_name LIKE 'E%';

-- 12
SELECT UPPER(Product.product_name), LOWER(Category.category_name)
FROM Product
JOIN Category ON Product.category_id=Category.category_id;