use ankit_new
go
/*

create table lifts 
(
 capacity_kg  int, 
 id           int
)

create table lift_passengers
(
 passenger_name  varchar(10) ,
 weight_kg       int         ,
 gender          varchar(1)  ,
 lift_id         int         
)

-- Insert script for lifts table
INSERT INTO lifts (id, capacity_kg) VALUES
(1, 300),
(2, 350),
(3, 150);

-- Insert script for passengers table
INSERT INTO lift_passengers (passenger_name, weight_kg, gender, lift_id) VALUES
('Rahul', 85, 'M', 1),
('Adarsh', 73, 'M', 1),
('Riti', 95, 'F', 1),
('Dheeraj', 80, 'M', 1),
('Vimal', 83, 'M', 2),
('Neha', 77, 'F', 2),
('Priti', 73, 'F', 2),
('Himanshi', 85, 'F', 2),
('Meera', 50, 'F', 3),
('Ira', 55, 'F', 3),
('Kia', 70, 'F', 3),
('Tanmay', 90, 'M', 3),
('Arpit', 110, 'M', 3),
('Raghav', 95, 'M', 3),
('Sonia', 120, 'F', 1),
('Tara', 130, 'F', 1),
('Farah', 140, 'F', 1),
('Kabir', 150, 'M', 2),
('Rehan', 160, 'M', 2),
('Naina', 145, 'F', 2),
('Gauri', 175, 'F', 2),
('Samar', 180, 'M', 2);

You are given a table of list of lifts , their maximum capacity and people along with their weight and gender who wants to enter into it. 
You need to make sure maximum people enter into the lift without lift getting overloaded but you need to give preference to female passengers first.

For each lift find the comma separated list of people who can be accomodated. 
The comma separated list should have female first and then people in the order of their weight in increasing order, 
display the output in increasing order of id.


*/

select *
from lifts

select *
from lift_passengers