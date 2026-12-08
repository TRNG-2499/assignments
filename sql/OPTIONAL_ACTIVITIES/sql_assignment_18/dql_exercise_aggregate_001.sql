-- 1
SELECT Salesperson.salesperson_name, SUM(Product.unit_price*Sale.quantity) AS revenue
FROM Salesperson
JOIN Sale ON Salesperson.salesperson_id=Sale.Salesperson_id
JOIN Product ON Sale.product_id=Product.product_id
GROUP BY Salesperson.salesperson_name ORDER BY revenue DESC;

-- 2
SELECT Product.product_name, SUM(Sale.quantity) AS total FROM Product
JOIN Sale ON Product.product_id=Sale.product_id
GROUP BY Product.product_name ORDER BY total DESC LIMIT 1;

-- 3
SELECT Product.product_name,
SUM(Product.unit_price*Sale.quantity) AS revenue,
SUM(Product.unit_cost*Sale.quantity) AS total_cost,
SUM(Sale.quantity * Product.unit_price - Sale.quantity * Product.unit_cost) AS profit
FROM Product
JOIN Sale ON Product.product_id=Sale.product_id
GROUP BY Product.product_name;

-- 4
SELECT Product.product_name,
(Product.unit_price - Product.unit_cost) AS margin
FROM Product
ORDER BY margin DESC LIMIT 1;

-- SG1
SELECT revenue_by_salesperson.region_name,
revenue_by_salesperson.salesperson_name,
MAX(revenue) FROM (
    SELECT Region.region_name, Salesperson.salesperson_name,
    SUM(Product.unit_price*Sale.quantity) AS revenue,
    ROW_NUMBER() OVER (
        PARTITION BY Region.region_name
        ORDER BY SUM(Product.unit_price * Sale.quantity) DESC
    ) AS rn
    FROM Region
    JOIN Salesperson ON Region.region_id=Salesperson.region_id
    JOIN Sale ON Salesperson.salesperson_id=Sale.salesperson_id
    JOIN Product ON Sale.product_id=Product.product_id
    GROUP BY Region.region_name, Salesperson.salesperson_name
) AS revenue_by_salesperson
WHERE rn = 1
GROUP BY revenue_by_salesperson.region_name,
revenue_by_salesperson.salesperson_name;

-- SG2
SELECT product_units_sold_by_region.region_name,
product_units_sold_by_region.product_name,
MAX(units_sold) AS total_units_sold
FROM (
    -- Get sales of each item per region
    SELECT Product.product_name AS top_product,
    SUM(Sale.quantity) AS units_sold,
    Region.region_name
    FROM Product
    JOIN Sale ON Product.product_id=Sale.product_id
    JOIN Salesperson ON Sale.salesperson_id=Salesperson.salesperson_id
    JOIN Region ON Salesperson.region_id=Region.region_id
    GROUP BY Region.region_name, Product.product_name
) AS product_units_sold_by_region
GROUP BY product_units_sold_by_region.region_name
ORDER BY total_units_sold DESC;