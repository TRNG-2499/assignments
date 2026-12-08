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
SELECT revenue_by_salesperson.region_name, MAX(revenue) FROM (
    SELECT Region.region_name, Salesperson.salesperson_name,
    SUM(Product.unit_price*Sale.quantity) AS revenue
    FROM Region
    JOIN Salesperson ON Region.region_id=Salesperson.region_id
    JOIN Sale ON Salesperson.salesperson_id=Sale.salesperson_id
    JOIN Product ON Sale.product_id=Product.product_id
    GROUP BY Region.region_name, Salesperson.salesperson_name
) AS revenue_by_salesperson
GROUP BY revenue_by_salesperson.region_name;
