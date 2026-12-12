select p.product_id, p.product_name, sum(s.quantity) as units_sold
from product as p
join sale as s
on p.product_id = s.product_id
group by p.product_id;


select p.product_name, 
	sum(p.unit_price * s.quantity) as total_revenue,
	sum(p.unit_cost * s.quantity) as total_cost,
	sum((p.unit_price * s.quantity) - (p.unit_cost * s.quantity)) as total_profit
from product as p
join sale as s
on p.product_id = s.product_id
group by p.product_id;


select p.product_name, (p.unit_price - p.unit_cost) as margin
from product as p
join sale as s
on p.product_id = s.product_id
group by p.product_id
order by margin desc
limit 1;


-- Stretch goal 1
select x.region_name, x.salesperson_name, x.total_revenue
from (
	select r.region_name, sp.salesperson_name, sum(p.unit_price * s.quantity) as total_revenue,
	rank() over (partition by r.region_id order by sum(p.unit_price * s.quantity) desc) as rnk
	from salesperson as sp
	join region as r on sp.region_id = r.region_id	
	join sale as s on s.salesperson_id = sp.salesperson_id	
	join product as p on p.product_id = s.product_id	
	group by sp.salesperson_id, r.region_id
) as x
where rnk = 1;
