use coding_problems
go
/*
You are given table of cricket match played in a ICC cricket tournament with the details of winner for each match. You need to derive a points table using below rules.

1- For each win a team gets 2 points. 
2- For a loss team gets 0 points.
3- In case of a draw both the team gets 1 point each.
Display team name , matches played, # of wins , # of losses and points.  
Sort output in ascending order of team name.

Table: icc_world_cup 
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| team_1      | varchar(10) |
| team_2      | varchar(10) |
| winner      | varchar(10) |
+-------------+-------------+

select * from icc_world_cup

CREATE TABLE icc_world_cup (
    team_1 VARCHAR(10),
    team_2 VARCHAR(10),
    winner VARCHAR(10)
);


INSERT INTO icc_world_cup (team_1, team_2, winner) VALUES
('India', 'SL', 'India'),
('SL', 'Aus', 'Draw'),
('SA', 'Eng', 'Eng'),
('Eng', 'NZ', 'NZ'),
('Aus', 'India', 'India'),
('Eng', 'SA', 'Draw'),
('WI', 'Ban', 'WI'),
('WI', 'Ban', 'Draw'),
('Ban', 'Ned', 'Ban'),
('Ned', 'Sco', 'Draw'),
('Sco', 'UAE', 'UAE'),
('UAE', 'Ire', 'Ire'),
('Ire', 'USA', 'Draw'),
('USA', 'Oman', 'USA'),
('Oman', 'Nam', 'Nam'),
('Nam', 'Sco', 'Sco'),
('Ban', 'USA', 'Ban'),
('Ned', 'Oman', 'Oman'),
('Ire', 'Nam', 'Ire'),
('Sco', 'Ban', 'Sco'),
('Afg', 'Nam', 'Nam'),
('Zim', 'NZ', 'Draw'),
('Ban', 'Pak', 'Draw'),
('Nam', 'India', 'India'),
('Pak', 'PNG', 'Pak'),
('SA', 'Zim', 'Draw'),
('SL', 'Aus', 'SL'),
('Pak', 'India', 'Pak'),
('NZ', 'PNG', 'NZ'),
('PNG', 'NZ', 'NZ'),
('Aus', 'Nam', 'Nam'),
('Eng', 'WI', 'WI'),
('Canada', 'Kenya', 'Draw'),
('Zim', 'SL', 'SL'),
('Kenya', 'Canada', 'Draw'),
('PNG', 'USA', 'USA'),
('Ned', 'WI', 'Draw'),
('Sco', 'Afg', 'Draw'),
('Afg', 'Ned', 'Ned'),
('UAE', 'Ire', 'UAE'),
('Ban', 'Pak', 'Ban'),
('Pak', 'PNG', 'Pak'),
('Pak', 'PNG', 'Draw'),
('Afg', 'HongKong', 'Afg'),
('Afg', 'Canada', 'Afg'),
('Zim', 'Afg', 'Zim'),
('Ire', 'Zim', 'Draw'),
('Canada', 'Aus', 'Canada'),
('Ban', 'Zim', 'Draw'),
('WI', 'Oman', 'Oman'),
('Canada', 'Afg', 'Canada'),
('SA', 'WI', 'WI'),
('Eng', 'NZ', 'Eng'),
('Ned', 'Canada', 'Ned'),
('Afg', 'Nepal', 'Draw'),
('Nepal', 'NZ', 'Nepal'),
('UAE', 'SL', 'SL'),
('SA', 'NZ', 'NZ'),
('HongKong', 'Pak', 'Pak'),
('Afg', 'Ned', 'Draw'),
('Afg', 'HongKong', 'Afg'),
('UAE', 'USA', 'USA'),
('PNG', 'Ban', 'PNG'),
('UAE', 'USA', 'USA'),
('India', 'NZ', 'NZ'),
('Oman', 'Ned', 'Oman'),
('Pak', 'Afg', 'Pak'),
('UAE', 'Sco', 'Sco'),
('SA', 'Eng', 'Draw'),
('Nepal', 'HongKong', 'Nepal'),
('Aus', 'UAE', 'UAE'),
('Ned', 'Zim', 'Draw'),
('USA', 'Ban', 'Ban'),
('PNG', 'USA', 'USA'),
('PNG', 'Ned', 'Ned'),
('PNG', 'Pak', 'PNG'),
('Afg', 'Nepal', 'Nepal'),
('PNG', 'WI', 'PNG'),
('USA', 'Aus', 'USA'),
('Nam', 'USA', 'USA'),
('Afg', 'Oman', 'Afg'),
('Zim', 'WI', 'Zim'),
('Zim', 'Nepal', 'Nepal'),
('NZ', 'WI', 'WI'),
('Aus', 'Pak', 'Aus'),
('SL', 'WI', 'WI'),
('Sco', 'Zim', 'Sco'),
('Kenya', 'Zim', 'Draw'),
('Oman', 'Ire', 'Oman'),
('PNG', 'Nam', 'Draw'),
('Zim', 'UAE', 'UAE'),
('Sco', 'USA', 'Sco'),
('WI', 'Pak', 'Pak'),
('Nam', 'Oman', 'Nam'),
('Aus', 'USA', 'Draw'),
('Eng', 'Aus', 'Aus'),
('Ire', 'Nam', 'Draw'),
('Canada', 'SA', 'Canada'),
('Eng', 'Oman', 'Eng'),
('PNG', 'Ire', 'Ire');
*/

;with cte
as
(
select team_1 team_name, case when team_1  = winner then 1 else 0 end winflg 
,case when winner  = 'draw' then 1 else 0 end drawflg 
from icc_world_cup
union all
select team_2, case when team_2  = winner then 1 else 0 end winflg 
,case when winner  = 'draw'  then 1 else 0 end drawflg 
from icc_world_cup
)
select team_name , count(*) match_played, sum(winflg) no_of_wins,
count(*) - sum(winflg) - sum(drawflg)  no_of_losses , 
( sum(winflg) * 2 ) +  sum(drawflg)  total_points
from cte
group by team_name
order by team_name



