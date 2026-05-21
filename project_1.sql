use project1;
-- 1)list all players who are forwards.
select player_id,first_name,last_name,nationality,age
from football_player
where position ="forward";

-- 2)find clubs founded before 1900
select club_name,city,country,founded
from football_club
where founded<1900;

-- 3)matches played in february 2024
select match_id,match_date,home_score,away_score,stadium
from football_match
where match_date between '2024-02-01' and '2024-02-28';

-- 4)players from england,spain or france
select first_name,last_name,nationality,position
from football_player
where nationality in('english','spanish','french');

-- 5)total goals scored by each player
select player_id,count(*) as total_goals
from football_goal
group by player_id
order by total_goals desc;

-- 6)average age of players by position
select position,round(avg(age),1) as avg_age
from football_player
group by position;

-- 7)highest and lowest transfer fee
select max(fee_million)as highest_fee_M, min(fee_million) as lowest_fee_M
from football_transfer;

-- 8) find clubs whose name contains 'united' or 'real'
select club_id,club_name,city,country
from football_club
where club_name like '%united' or club_name like '%real%';

-- 9)players who scored more than 1 goal
select player_id,count(*) as goals
from football_goal
group by player_id
having count(*)>1
order by goals desc;

-- 10)player name with their club name
select p.first_name,p.last_name,p.position,c.club_name
from football_player p
join football_club c on p.club_id=c.club_id
order by c.club_name;

-- 11)match details with home and away club names
select c1.club_name as home_team, c2.club_name as away_team,m.match_date,m.home_score,m.away_score,m.stadium
from football_match m
join football_club c1 on m.home_club_id=c1.club_id
join football_club c2 on m.away_club_id=c2.club_id
order by m.match_date;

-- 12)player name, club and goals scored
select p.first_name,p.last_name,c.club_name,count(g.goal_id) as goals
from football_player p
join football_club c on p.club_id=c.club_id
join football_goal g on p.player_id=g.player_id
group by p.player_id,p.first_name,p.last_name,c.club_name
order by goals desc;

-- 13)all clubs and number of players they have in the list
select c.club_name,count(p.player_id) as total_players
from football_club c
left join football_player p  on c.club_id=p.club_id
group by c.club_name
order by total_players desc;

-- 14)transfer details with player and club names
select p.first_name,p.last_name,
c1.club_name as from_club,
c2.club_name as to_club,
t.fee_million as fee_M,
t.transfer_year
from football_transfer t 
join football_player p on t.player_id=p.player_id
join football_club c1 on t.from_club_id=c1.club_id
join football_club c2 on t.to_club_id=c2.club_id
order by t.fee_million desc;

-- 15)players older than average age
select first_name,last_name,age,position 
from football_player
where age > (select avg(age) from football_player)
order by age desc;

-- 16)classifying players by age group
select first_name,last_name,age,position,
case when age<24 then 'young talent'
when age between 24 and 29 then 'prime'
else 'experienced'
end as age_group
from football_player
order by age;

-- 17)top 5 goal scorers
select p.first_name,p.last_name,c.club_name, count(g.goal_id) as total_goals
from football_player p 
join football_goal g on p.player_id=g.player_id
join football_club c on p.club_id=c.club_id
group by p.player_id,p.first_name,p.last_name,c.club_name
order by total_goals desc
limit 5;

-- 18)total goals per player and filtering player who scored more than 2 goals
with player_goals_cte as(
select player_id,count(*) as total_goals
from football_goal
group by player_id)
select p.first_name,p.last_name,p.position,pg.total_goals
from player_goals_cte pg
join football_Player p on pg.player_id=p.player_id
where pg.total_goals>2
order by pg.total_goals desc;

-- 19)rank players by total goals they scored
select p.first_name,p.last_name,p.position,count(g.goal_id) as total_goals,
rank() over(order by count(g.goal_id) desc) as goal_rank
from football_player p
join football_goal g on p.player_id=g.player_id
group by p.player_id,p.first_name,p.last_name,p.position
order by goal_rank;

-- 20)rank players by goals within each position
select p.first_name,p.last_name,p.position,count(g.goal_id) as total_goals,
rank()over(partition by p.position order by count(g.goal_id) desc) as rank_in_position
from football_player p
join football_goal g on p.player_id=g.player_id
group by p.player_id,p.first_name,p.last_name,p.position
order by p.position,rank_in_position;