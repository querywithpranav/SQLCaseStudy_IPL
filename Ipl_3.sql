-- Q7. Classify players as 'High', 'Medium', or 'Low' priced based on the following rules:
-- High: Price > ₹15 crore
-- Medium: Price between ₹5 crore and ₹15 crore
-- Low: Price < ₹5 crore


select player, price_in_cr, team,
	case
		when price_in_cr > 15 then 'high'
        when price_in_cr between 5 and 15 then 'medium'
        else 'low'
	end	as 'price_category'
from iplplayers
ORDER BY
    CASE
        WHEN price_in_cr > 15 THEN 1
        WHEN price_in_cr BETWEEN 5 AND 15 THEN 2
        ELSE 3
    END,
    price_in_cr desc; # isse high, medium or low order m ajayega

# And find out the number of players in each bracket.
with CTE_1 as(
select player, price_in_cr, team,
	case
		when price_in_cr > 15 then 'high'
        when price_in_cr between 5 and 15 then 'medium'
        else 'low'
	end	as 'price_category'
from iplplayers)

select team, price_category, count(*) as 'noofplayers'
from cte_1
group by team,price_category
order by team, price_category;

#8 find the average price of indian players and compare it with overseas players using a subquery:
select * from iplplayers;

select 'indian' as playertype,
(select avg(price_in_cr)  from iplplayers
where `type` like 'indian%') as avg_price 
union all
select 'overseas' as playertype,
(select avg(price_in_cr)   from iplplayers
where `type` like 'overseas%')as avg_price;

#9 identify players who earn more than the average price than their team

select player, team, price_in_cr
from iplplayers p
where price_in_cr>
(select avg(price_in_cr) from iplplayers
where team = p.team);

# same thing using CTE
WITH cte_1 AS (
    SELECT
        team,
        AVG(price_in_cr) AS avg_price
    FROM iplplayers
    GROUP BY team
)

SELECT
    p.team,
    p.player,
    p.price_in_cr,
    c.avg_price
FROM iplplayers p
JOIN cte_1 c
    ON p.team = c.team
WHERE p.price_in_cr > c.avg_price;

#10 for each role find the most expensive player and their price using a correalted sub query
select * from iplplayers;

select player, team, `role`, price_in_cr
from iplplayers p
where price_in_cr=
(select max(price_in_cr)
from iplplayers
where `role` = p.`role`);


# using cte


with cte_2 as (select max(price_in_cr) as maxx, `role`
from iplplayers
group by `role`)

SELECT
    p.player,
    p.`role`,
    p.team,
    p.price_in_cr
FROM iplplayers p
JOIN cte_2 c
    ON p.`role` = c.`role`
    where p.price_in_cr = c.maxx;





































