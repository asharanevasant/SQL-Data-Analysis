use coding_problems
go
/*
You are given the data of employees along with their salary and department. Write an SQL to find list of employees who have salary greater than average employee salary of the company.  However, while calculating the company average salary to compare with an employee salary do not consider salaries of that employee's department, display the output in ascending order of employee ids.

Table: employee
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| emp_id      | int         |
| salary      | int         |
| department  | varchar(15) |
+-------------+-------------+

Output:
+--------+--------+-------------+
| emp_id | salary | department  |
+--------+--------+-------------+
|    102 |  50000 | Analytics   |
|    103 |  45000 | Engineering |
|    104 |  48000 | Engineering |
|    105 |  51000 | Engineering |
|    106 |  46000 | Science     |
|    110 |  55000 | Engineering |
|    112 |  47000 | Analytics   |
|    115 |  60000 | Legal       |
|    117 |  45100 | Engineering |
|    118 |  69200 | Finance     |
|    123 |  50200 | Analytics   |
|    125 |  68100 | Engineering |
|    130 |  48800 | Marketing   |
|    134 |  66300 | Finance     |
|    135 |  47800 | Engineering |
|    137 |  47500 | Finance     |
|    138 |  51100 | Engineering |
|    143 |  45700 | Marketing   |
|    151 |  58300 | HR          |
|    153 |  49600 | Analytics   |
|    160 |  45500 | HR          |
|    164 |  55600 | Marketing   |
|    170 |  50300 | Science     |
|    171 |  45600 | Finance     |
|    172 |  51300 | Analytics   |
|    175 |  62300 | Finance     |
|    176 |  45100 | Marketing   |
|    177 |  55900 | Science     |
|    179 |  63200 | Finance     |
|    181 |  47100 | Finance     |
|    185 |  54600 | Marketing   |
|    186 |  72900 | Finance     |
|    187 |  59100 | Marketing   |
|    190 |  50600 | HR          |
|    191 |  51400 | Science     |
|    195 |  54800 | HR          |
|    196 | 249939 | Executive   |
|    198 |  45134 | HR          |
+--------+--------+-------------+



-- 1. Create the table structure
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    salary INT,
    department VARCHAR(15)
);

-- 2. Insert the records
INSERT INTO employee (emp_id, salary, department) VALUES
-- Data from Image 1
(100, 40000, 'Analytics'),
(101, 30000, 'Analytics'),
(102, 50000, 'Analytics'),
(103, 45000, 'Engineering'),
(104, 48000, 'Engineering'),
(105, 51000, 'Engineering'),
(106, 46000, 'Science'),
(107, 38000, 'Science'),
(108, 37000, 'Science'),
(109, 42000, 'Analytics'),
(110, 55000, 'Engineering'),

-- Data from Image 2
(111, 39000, 'Science'),
(112, 47000, 'Analytics'),
(113, 43000, 'Engineering'),
(114, 36000, 'Science'),
(115, 60000, 'Legal'),
(116, 25300, 'Science'),
(117, 45100, 'Engineering'),
(118, 69200, 'Finance'),
(119, 40200, 'Support'),
(120, 42900, 'HR'),
(121, 40100, 'Analytics'),
(122, 28000, 'HR'),
(123, 50200, 'Analytics'),
(124, 28300, 'Support'),

-- Data from Image 3
(125, 68100, 'Engineering'),
(126, 37000, 'Sales'),
(127, 44300, 'Analytics'),
(128, 32700, 'HR'),
(129, 22100, 'Analytics'),
(130, 48800, 'Marketing'),
(131, 25700, 'Marketing'),
(132, 35700, 'Sales'),
(133, 36200, 'Support'),
(134, 66300, 'Finance'),
(135, 47800, 'Engineering'),
(136, 30000, 'Science'),
(137, 47500, 'Finance'),
(138, 51100, 'Engineering'),

-- Data from Image 4
(139, 22800, 'HR'),
(140, 43000, 'Marketing'),
(141, 41300, 'Support'),
(142, 39900, 'HR'),
(143, 45700, 'Marketing'),
(144, 37200, 'HR'),
(145, 37800, 'Sales'),
(146, 42000, 'Engineering'),
(147, 44000, 'Science'),
(148, 31900, 'HR'),
(149, 40600, 'Support'),
(150, 37700, 'Analytics'),
(151, 58300, 'HR'),
(152, 43100, 'Science'),

-- Data from Image 5
(153, 49600, 'Analytics'),
(154, 29600, 'Marketing'),
(155, 42600, 'Marketing'),
(156, 19800, 'HR'),
(157, 33000, 'Sales'),
(158, 41100, 'Support'),
(159, 36900, 'Analytics'),
(160, 45500, 'HR'),
(161, 23600, 'Science'),
(162, 44200, 'Marketing'),
(163, 36300, 'Sales'),
(164, 55600, 'Marketing'),
(165, 31600, 'Sales'),
(166, 35600, 'HR'),

-- Data from Image 6
(167, 44200, 'Sales'),
(168, 16800, 'Support'),
(169, 30400, 'Science'),
(170, 50300, 'Science'),
(171, 45600, 'Finance'),
(172, 51300, 'Analytics'),
(173, 40700, 'Engineering'),
(174, 29500, 'Analytics'),
(175, 62300, 'Finance'),
(176, 45100, 'Marketing'),
(177, 55900, 'Science'),
(178, 33600, 'Sales'),
(179, 63200, 'Finance'),
(180, 32800, 'Science'),

-- Data from Image 7
(181, 47100, 'Finance'),
(182, 26900, 'Support'),
(183, 41900, 'Engineering'),
(184, 40800, 'Analytics'),
(185, 54600, 'Marketing'),
(186, 72900, 'Finance'),
(187, 59100, 'Marketing'),
(188, 42700, 'HR'),
(189, 42300, 'Analytics'),
(190, 50600, 'HR'),
(191, 51400, 'Science'),
(192, 26100, 'Support'),
(193, 33900, 'Marketing'),
(194, 32100, 'Support'),

-- Data from Image 8
(195, 54800, 'HR'),
(196, 249939, 'Executive'),
(197, 45133, 'HR'),
(198, 45134, 'HR'),
(199, 45132, 'HR');

*/
select *
from employee e1
where salary > 
  (
    select avg(salary) from employee e2
    where e1.department != e2.department
  )
order by emp_id;
