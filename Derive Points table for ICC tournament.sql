/*
select *
from icc_world_cup

insert into icc_world_cup
select 'Aus','India','Draw'


*/
;with cte
as
(
	select team_1, case when team_1 = winner then 1 else 0 end winflg, case when winner = 'Draw' then 1 else 0 end draw
	from icc_world_cup
	union all
	select team_2, case when team_2 = winner then 1 else 0 end winflg, case when winner = 'Draw' then 1 else 0 end draw
	from icc_world_cup
)
select team_1 as team, count(1) no_of_matches_played, sum(winflg) matches_won,count(1) - sum(winflg) matches_losses,
sum(draw) no_of_draw
from cte
group by team_1
order by matches_won

