/*
boAt Lifestyle is focusing on influencer marketing to build and scale their brand. 
They want to partner with power creators for their upcoming campaigns. 
The creators should satisfy below conditions to qualify:

1- They should have 100k+ followers on at least 2 social media platforms and
2- They should have at least 50k+ views on their latest YouTube video.
Write an SQL to get creator id and name satisfying above conditions.

 

Table: creators
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| id          | int         |
| name        | varchar(10) |
| followers   | int         |
| platform    | varchar(10) |
+-------------+-------------+
Table: youtube_videos
+--------------+-----------+
| COLUMN_NAME  | DATA_TYPE |
+--------------+-----------+
| id           | int       |
| creator_id   | int       |
| publish_date | date      |
| views        | int       |
+--------------+-----------+



-- Create creators table
CREATE TABLE creators (
    id INT,
    name VARCHAR(10),
    platform VARCHAR(10),
    followers INT
);

-- Create youtube_videos table
CREATE TABLE youtube_videos (
    id INT,
    creator_id INT,
    publish_date DATE,
    views INT
);

-- Insert data into creators table
INSERT INTO creators (id, name, platform, followers) VALUES
(100, 'Ankit', 'YouTube', 90000),
(100, 'Ankit', 'LinkedIn', 150000),
(101, 'Warikoo', 'YouTube', 500000),
(101, 'Warikoo', 'LinkedIn', 600000),
(101, 'Warikoo', 'Instagram', 800000),
(102, 'Dhruv', 'LinkedIn', 60000),
(102, 'Dhruv', 'YouTube', 900000),
(102, 'Dhruv', 'Instagram', 800000),
(103, 'Ravi', 'YouTube', 100000),
(103, 'Ravi', 'LinkedIn', 120000),
(103, 'Ravi', 'Instagram', 95000),
(104, 'Neha', 'YouTube', 250000),
(104, 'Neha', 'LinkedIn', 300000),
(104, 'Neha', 'Instagram', 350000),
(105, 'Amit', 'YouTube', 450000),
(105, 'Amit', 'LinkedIn', 500000),
(105, 'Amit', 'Instagram', 550000);

-- Insert data into youtube_videos table
INSERT INTO youtube_videos (id, creator_id, publish_date, views) VALUES
(1, 100, '2024-01-01', 52000),
(2, 100, '2024-01-06', 62000),
(3, 101, '2024-01-05', 59000),
(4, 101, '2024-01-07', 22000),
(5, 102, '2024-01-05', 70000),
(6, 102, '2024-01-09', 90000),
(7, 103, '2024-01-11', 48000),
(8, 103, '2024-01-12', 53000),
(9, 104, '2024-01-15', 76000),
(10, 104, '2024-01-17', 81000),
(11, 105, '2024-01-20', 95000),
(12, 105, '2024-01-22', 99000);

1- They should have 100k+ followers on at least 2 social media platforms and
2- They should have at least 50k+ views on their latest YouTube video.

id          name      
----------- ----------
        102 Dhruv     
        104 Neha      
        105 Amit  

*/
;with social_media_platforms_cte
as
(
  select id,name, count(PLATFORM) social_media_platforms_cnt
  from creators 
  where followers > 100000
  group by id,name
  having count(PLATFORM)>=2
)
, youtube_videos_cte
as
(
  select *, ROW_NUMBER() over(partition by creator_id order by publish_date desc) rn
  from youtube_videos u

)
select sc.id, name
from social_media_platforms_cte sc
join youtube_videos_cte yc
on sc.id = yc.creator_id
where rn = 1 and views > 50000

