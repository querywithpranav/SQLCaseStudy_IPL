#4 Rank players by their price within each team and list the top 2 for every team;

select * from iplplayers
order by team;

with rankedplayers as(
select player, team, price_in_cr,
row_number () over (partition by team order by price_in_cr desc) as 'rank'
from iplplayers
)

select * from rankedplayers
where `rank`<= 2;

#5 find the most expensive player from each team, along with the second most expensive player's name and price
with CT as (
select player, team, price_in_cr,
row_number () over (partition by team order by price_in_cr desc) as 'RA'
from iplplayers
)
select team,
	Max(Case when ra = 1 then player end) as 'mostexpensive',
    Max(Case when ra = 1 then price_in_cr end) as 'highest',
    Max(Case when ra = 2 then player end) as 'secondmostexpensive',
    Max(Case when ra = 2 then price_in_cr end) as 'secondmostexpensive'
from CT
group by team; #becoz each team hai

#upr max ya min kuch bi dedia kyuki with groupby ek aggregate fnctn dena hota h

#6 calculate the percentage contribution of each player's price to their team's total spending

select player, team, price_in_cr,
	cast((price_in_cr/sum(price_in_cr) over (partition by team)) * 100 as decimal (10,2)) as 'contri'
from iplplayers;





































