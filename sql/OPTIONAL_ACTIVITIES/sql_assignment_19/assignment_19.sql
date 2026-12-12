-- Arithmetic and Aggregate
select product_name, unit_cost, unit_price, (unit_price - unit_cost) as profit
from product;


select c.category_name, sum(p.unit_cost * p.stock_quantity)
from category as c
join product as p on p.category_id = c.category_id
group by c.category_id;


select product_name, (unit_price * stock_quantity) as total_revenue
from product as p;


select avg(unit_price - unit_cost)
from product;


select 
	product_name,
	sum(quantity_sold) as total_units_sold,
	(sum(quantity_sold) * unit_price) as total_revenue,
	(sum(quantity_sold) * unit_cost) as total_cost,
	( (sum(quantity_sold) * unit_price) - (sum(quantity_sold) * unit_cost) ) as total_profit
from product as p
join sale as s on s.product_id = p.product_id
group by p.product_id;


-- Technically can do without subquery + window function
-- but why not use it for fun?
select product_name, total_profit
from (
	select product_name, 
		((sum(quantity_sold) * unit_price) - (sum(quantity_sold) * unit_cost)) as total_profit,
		rank() over (order by ((sum(quantity_sold) * unit_price) - (sum(quantity_sold) * unit_cost)) desc) as rnk  
	from product as p
	join sale as s on s.product_id = p.product_id
	group by p.product_id
) as x
where rnk < 4;



-- String Operations
select product_name, length(product_name) as name_length
from product
order by name_length desc
limit 1;


select product_name, length(product_name) as name_length
from product
order by name_length asc
limit 1;


select product_name
from product
where product_name like '% %';


select category_name
from category
where category_name like 'E%';


select upper(product_name), lower(category_name)
from product as p
join category as c on c.category_id = p.product_id;