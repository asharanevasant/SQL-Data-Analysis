use coding_problems
go
/*
You are given the table of employee details. 
Write an SQL to find details of employee with salary more than their manager salary but they joined the company after the manager joined.

Display employee name, salary and joining date along with their manager's salary and joining date, 
sort the output in ascending order of employee name.

Please note that manager id in the employee table referring to emp id of the same table.

 

CREATE TABLE employee_manager (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(10),
    joining_date DATE,
    salary INT,
    manager_id INT
);


INSERT INTO employee_manager (emp_id, emp_name, joining_date, salary, manager_id) VALUES
-- Data from Image 1
(1, 'Ankit', '2021-01-01', 10000, 4),
(2, 'Mohit', '2022-05-01', 15000, 5),
(3, 'Vikas', '2023-06-01', 10000, 4),
(4, 'Rohit', '2022-02-01', 5000, 2),
(5, 'Mudit', '2021-03-01', 12000, 6),
(6, 'Agam', '2024-02-01', 12000, 2),
(7, 'Sanjay', '2024-02-21', 9000, 2),
(8, 'Ashish', '2023-01-05', 5000, 2),
(9, 'Mukesh', '2020-02-03', 6000, 6),
(10, 'Rakesh', '2022-08-01', 7000, 6),
(11, 'Kunal', '2023-05-01', 12000, 4),

-- Data from Image 2
(12, 'Nitin', '2021-04-01', 4000, 5),
(13, 'Tarun', '2020-11-11', 7000, 6),
(14, 'Gaurav', '2021-07-10', 3000, 2),
(15, 'Amit', '2022-01-01', 6000, 3),
(16, 'Rohin', '2020-06-15', 2000, 5),
(17, 'Vipul', '2023-02-20', 8000, 6),
(18, 'Lokesh', '2022-03-18', 9000, 6),
(19, 'Suresh', '2021-09-25', 6500, 3),
(20, 'Harish', '2023-01-20', 5500, 5),
(21, 'Eqsal', '2024-06-01', 5000, 4),
(22, 'Samedate', '2022-02-01', 9000, 4),
(23, 'Nextday', '2022-02-02', 5001, 4),
(24, 'Ceo', '2019-01-01', 50000, NULL),
(25, 'Orphan', '2024-01-01', 99000, 999),

-- Data from Image 3
(26, 'Selfboss', '2023-03-03', 20000, 26),
(27, 'Leapday', '2024-02-29', 13000, 6),
(28, 'Earlybird', '2020-01-01', 30000, 7),
(29, 'Bhargav', '2020-04-13', 8000, 19),
(30, 'Mansi', '2023-08-20', 5500, 8),
(31, 'Gopal', '2021-05-31', 8500, 22),
(32, 'Chhavi', '2022-09-01', 4000, 18),
(33, 'Eshwar', '2021-06-28', 3500, 29),
(34, 'Rajat', '2024-08-09', 12000, 11),
(35, 'Chandan', '2020-02-07', 55500, 24),
(36, 'Chirayu', '2023-04-27', 9500, 2),
(37, 'Kartik', '2024-08-26', 5500, 20),
(38, 'Zarna', '2022-08-19', 14000, 11),
(39, 'Gautam', '2020-06-05', 12000, 15),

-- Data from Image 4
(40, 'Mayank', '2022-03-31', 9500, 13),
(41, 'Anjali', '2022-08-17', 8000, 15),
(42, 'Umesh', '2023-09-08', 4501, 23),
(43, 'Devansh', '2023-07-02', 10000, 30),
(44, 'Tejas', '2021-09-15', 9500, 36),
(45, 'Zaid', '2020-07-27', 5500, 33),
(46, 'Fateh', '2022-10-29', 10000, 36),
(47, 'Darshan', '2023-02-21', 4500, 4),
(48, 'Heena', '2026-02-12', 2500, 37),
(49, 'Jayant', '2022-03-01', 5000, 33),
(50, 'Rekha', '2022-10-08', 4501, 23),
(51, 'Jignesh', '2022-05-18', 12500, 1),
(52, 'Simran', '2022-06-17', 10500, 40),
(53, 'Keshav', '2018-12-10', 9500, 39),

-- Data from Image 5
(54, 'Nandini', '2021-12-22', 10500, 41),
(55, 'Yogesh', '2022-01-01', 9000, 38),
(56, 'Gunjan', '2023-11-27', 8500, 52),
(57, 'Lakshya', '2022-03-02', 5000, 3),
(58, 'Hitesh', '2022-05-10', 9500, 56),
(59, 'Nakul', '2020-12-07', 7500, 1),
(60, 'Shaurya', '2021-03-07', 12500, 18),
(61, 'Eklavya', '2021-07-15', 2500, 12),
(62, 'Bhuvan', '2020-06-16', 8500, 5),
(63, 'Kavya', '2024-06-14', 4500, 17),
(64, 'Trisha', '2023-05-21', 14000, 43),
(65, 'Lalit', '2023-07-16', 19000, 38),
(66, 'Naveen', '2024-10-28', 6001, 42),
(67, 'Parth', '2020-06-28', 4500, 15),

-- Data from Image 6
(68, 'Harsh', '2023-01-19', 5001, 50),
(69, 'Lata', '2023-10-22', 94500, 25),
(70, 'Urmila', '2022-09-15', 1000, 33),
(71, 'Vaani', '2022-05-18', 6000, 56),
(72, 'Yuvraj', '2023-12-31', 6000, 3),
(73, 'Vinay', '2020-06-02', 13000, 5),
(74, 'Tanmay', '2024-04-14', 21500, 65),
(75, 'Ojasvi', '2021-07-14', 9000, 29),
(76, 'Om', '2021-07-29', 12000, 29),
(77, 'Abhinav', '2022-08-28', 9500, 4),
(78, 'Hrithik', '2024-06-10', 26000, 74),
(79, 'Falguni', '2020-09-08', 14500, 55),
(80, 'Yukta', '2019-06-28', 9000, 39),
(81, 'Aarav', '2024-03-19', 4000, 7),

-- Data from Image 7 & Image 8
(82, 'Dhruv', '2022-09-05', 5500, 10),
(83, 'Vedant', '2025-02-08', 8000, 21),
(84, 'Payal', '2020-07-30', 1000, 33),
(85, 'Ekansh', '2022-07-26', 9000, 72),
(86, 'Bhoomi', '2021-07-21', 31000, 28),
(87, 'Ishan', '2023-04-19', 3500, 22),
(88, 'Aditya', '2021-08-23', 4500, 49),
(89, 'Bhavesh', '2020-05-16', 10000, 13),
(90, 'Ishita', '2024-01-30', 6500, 87),
(91, 'Girish', '2025-02-12', 94500, 25),
(92, 'Deepa', '2022-02-04', 29500, 86),
(93, 'Chaitanya', '2024-09-11', 13000, 65),
(94, 'Rudra', '2024-04-18', 3001, 42),
(95, 'Madhav', '2022-08-26', 7000, 3),
(96, 'Uddhav', '2025-03-14', 1000, 42),
(97, 'Pranay', '2022-06-21', 6500, 44),
(98, 'Juhi', '2018-12-31', 55500, 35),
(99, 'Imran', '2022-08-30', 10500, 71),
(100, 'Sahil', '2024-11-17', 100500, 69);

*/

select  e.emp_name ,e.salary,e.joining_date ,m.salary manager_salary ,m.joining_date manager_joining_date 
FROM employee_manager e
join employee_manager m
on e.manager_id = m.emp_id
and e.salary > m.salary
and e.joining_date > m.joining_date
--where e.emp_id in (2,3,11)
order by e.emp_name


