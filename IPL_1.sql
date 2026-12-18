select * from iplplayers;

#1 find the total spending on players for each team
select team, sum(price_in_cr) as 'total spending'
from iplplayers
group by team
order by sum(price_in_cr) desc; # alias name 'total spending' will work in my sql

#2 find the top 3 highest-paid 'all-rounders' across all team
select team, price_in_cr, player
from iplplayers
where `role` = 'All-rounder'
order by price_in_cr desc
limit 3;

#3 find the highest priced player in each team
select player, price_in_cr, team
from iplplayers
order by price_in_cr desc; # isse highest paid players agaye hr team ke

# now find max price from each of the team
with CTE_MP as (
	select team, max(price_in_cr) as 'maxprice'
	from iplplayers
	group by team
)

select i.player, i.team, c.maxprice
from iplplayers i 
join
CTE_MP c on i.team = c.team
where i.Price_in_cr = c.maxprice;




























