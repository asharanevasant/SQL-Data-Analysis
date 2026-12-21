use coding_problems
go
/*

Suppose you are a data analyst working for ride-sharing platform Uber. Uber is interested in analyzing 
the performance of drivers based on their ratings and wants to categorize them into different performance tiers. 

Write an SQL query to categorize drivers equally into three performance tiers (Top, Middle, and Bottom) 
based on their average ratings. Drivers with the highest average ratings should be placed in the top tier, 
drivers with ratings below the top tier but above the bottom tier should be placed in the middle tier, 
and drivers with the lowest average ratings should be placed in the bottom tier. 
Sort the output in decreasing order of average rating.

Table : driver_ratings
+-------------+--------------+
| COLUMN_NAME | DATA_TYPE    |
+-------------+--------------+
| driver_id   | int          |
| avg_rating  | decimal(3,2) |
+-------------+--------------+


CREATE TABLE driver_ratings (
    driver_id INT PRIMARY KEY,
    avg_rating DECIMAL(3, 2)
);

INSERT INTO driver_ratings (driver_id, avg_rating) VALUES
(1, 4.80),
(2, 4.50),
(3, 3.90),
(4, 4.20),
(5, 4.70),
(6, 3.60),
(7, 4.90),
(8, 3.80),
(9, 4.40),
(10, 3.50),
(11, 4.10),
(12, 4.60),
(13, 4.85),
(14, 3.00),
(15, 2.90),
(16, 2.80),
(17, 3.10),
(18, 3.20),
(19, 2.70),
(20, 2.60),
(21, 4.15),
(22, 4.93),
(23, 2.26),
(24, 4.69),
(25, 1.34),
(26, 3.08),
(27, 4.57),
(28, 1.70),
(29, 1.13),
(30, 1.00),
(31, 3.82),
(32, 3.64),
(33, 3.55),
(34, 4.99),
(35, 3.06),
(36, 2.32),
(37, 4.64),
(38, 3.97),
(39, 4.14),
(40, 3.30),
(41, 3.67),
(42, 1.90),
(43, 2.21),
(44, 3.22),
(45, 1.54),
(46, 3.14),
(47, 2.19),
(48, 1.50),
(49, 4.92),
(50, 3.59),
(51, 3.33),
(52, 4.37),
(53, 3.37),
(54, 1.17),
(55, 2.47),
(56, 4.16),
(57, 1.19),
(58, 3.96),
(59, 4.48),
(60, 1.62),
(61, 2.50),
(62, 2.38),
(63, 2.53),
(64, 2.12),
(65, 4.44),
(66, 2.15),
(67, 1.16),
(68, 2.65),
(69, 3.70),
(70, 3.02),
(71, 4.75),
(72, 2.74),
(73, 4.91),
(74, 2.57),
(75, 1.06),
(76, 1.53),
(77, 3.89),
(78, 4.49),
(79, 2.14),
(80, 5.00),
(81, 2.09),
(82, 1.15),
(83, 3.39),
(84, 1.03),
(85, 3.69),
(86, 3.25),
(87, 4.04),
(88, 1.63),
(89, 1.01),
(90, 4.84),
(91, 3.21),
(92, 3.44),
(93, 1.99),
(94, 4.26),
(95, 3.01),
(96, 4.61),
(97, 1.97),
(98, 3.51),
(99, 2.20),
(100, 3.66),
(101, 2.81);

*/
;with cte
as
(
	select 
		* ,ntile(3) over(order by avg_rating desc)  as tier
	from driver_ratings
)
select 
	driver_id,	
	avg_rating,
	case when tier = 1 then 'Top' when tier = 2 then 'Middle' else 'Bottom' end performance_tier
from cte
order by avg_rating desc