--1.Write a query to display the employee names and their department names 
--  from EMP,DEPT tables.

SELECT ENAME,DNAME FROM EMP AS E
INNER JOIN DEPT AS D 
ON E.DEPTNO = D.DEPTNO


--2.Write a query to display the employee names and their locations from 
--  EMP,DEPT tables.

SELECT ENAME,LOC FROM EMP AS E
INNER JOIN DEPT AS D 
ON E.DEPTNO = D.DEPTNO

--3.Write a query to display the employees who are working in the location CHICAGO 
--  from EMP,DEPT tables.


--Note: If we want to filter the data after joining condition then we are
--      using either AND operator or WHERE clause also.

SELECT ENAME,LOC FROM EMP AS E
INNER JOIN DEPT AS D 
ON E.DEPTNO = D.DEPTNO
WHERE LOC = 'CHICAGO'

--4.Write a query to display number of employees working in each location from
--  EMP,DEPT tables by using equi join or inner join.

SELECT LOC, COUNT(*) AS TOTAL_EMP FROM EMP AS E
INNER JOIN DEPT AS D 
ON E.DEPTNO = D.DEPTNO
GROUP BY LOC
--5.Write a query to display dname,sum(sal) from EMP,DEPT tables by using 
--  equi join or inner join.

SELECT DNAME, SUM(SAL) AS TOTAL_SAL FROM EMP AS E
INNER JOIN DEPT AS D 
ON E.DEPTNO = D.DEPTNO
GROUP BY DNAME

--6.Write a query to display department name and sum of salaries and whose
--  sum of salaries is more than 9000 from EMP,DEPT tables.


SELECT DNAME, SUM(SAL) AS TOTAL_SAL FROM EMP AS E
INNER JOIN DEPT AS D 
ON E.DEPTNO = D.DEPTNO
GROUP BY DNAME
HAVING SUM(SAL) > 9000

--7.Write an SQL query to generate a report from EMP,DEPT tables 
--  showing.[Pronounce Solutions Interview Question]


--    - Department Name

--    - Number of Employees

--    - Total Salary

--    - Average Salary


SELECT DNAME,COUNT(*) AS NO_OF_EMP, SUM(SAL) AS TOTAL_SAL, AVG(SAL) AS TOTAL_AVG_SAL
FROM EMP AS E
INNER JOIN DEPT AS D 
ON E.DEPTNO = D.DEPTNO
GROUP BY DNAME


--8.Write a query to display the employee details and department details of the employee
--  BLAKE from the EMP,DEPT tables.

SELECT * FROM EMP AS E
INNER JOIN DEPT AS D
ON E.DEPTNO = D.DEPTNO
WHERE ENAME = 'BLAKE'

CREATE TABLE FACULTY
(
    FID INT PRIMARY KEY,
    FNAME VARCHAR(20),
    SUBJECT VARCHAR(10),
    AGE INT
);



INSERT INTO FACULTY VALUES
(1001, 'MURALI', 'ORACLE', 38),
(1002, 'HARI KRISHNA', 'CORE JAVA', 36),
(1003, 'SHIV CHAITANYA', 'ORACLE', 32);



CREATE TABLE STUDENTENROLLMENT
(
    SNAME VARCHAR(50),
    FID INT,
    FOREIGN KEY (FID) REFERENCES FACULTY(FID)
);



INSERT INTO STUDENTENROLLMENT VALUES
('GOWTHAM',  1001),
('SUBBARAO', 1001),
('GOWTHAM',  1002),
('SHREYAS',  1001),
('ANUSHKA',  NULL),
('SURYA',    NULL),
('SUBBARAO', 1002),
('KAVYA',    1003);


--9.Write a query to display student names and their faculty names
--  from studentenrollment and faculty tables.

SELECT SNAME,FNAME FROM STUDENTENROLLMENT AS S
INNER JOIN FACULTY AS F
ON F.FID = S.FID

--10.Write query to display the students names and along with their faculty name,
--   subject,age.Display only the students who are learning ORACLE.
--ANS:-

SELECT SNAME,FNAME,SUBJECT,AGE FROM STUDENTENROLLMENT AS S
INNER JOIN FACULTY AS F
ON F.FID = S.FID
WHERE SUBJECT = 'ORACLE'

--11.Write a query to display the student names(whose names start with 'S')
--   along with their faculty name, subject,and age.Display only those students

SELECT SNAME,FNAME,SUBJECT,AGE FROM STUDENTENROLLMENT AS S
INNER JOIN FACULTY AS F
ON F.FID = S.FID
WHERE SNAME LIKE 'S%' AND SUBJECT = 'ORACLE' AND AGE BETWEEN 35 AND 40

--12.Write query to display the student names along with their faculty name,
--   subject,age.Display only the students who are learning CORE JAVA.

SELECT SNAME,FNAME,SUBJECT,AGE FROM STUDENTENROLLMENT AS S
INNER JOIN FACULTY AS F
ON F.FID = S.FID
WHERE SUBJECT = 'CORE JAVA'

CREATE TABLE PASSENGER
(
PASSENGER_ID INT PRIMARY KEY,
FIRST_NAME VARCHAR(10),
LAST_NAME VARCHAR(10),
CONTACT VARCHAR(10)
);

INSERT INTO PASSENGER VALUES(101,'ANUSHKA', 'SHETTY', '9876543210');
INSERT INTO PASSENGER VALUES(102,'SHREYAS', 'IYAR',   '9123456789');
INSERT INTO PASSENGER VALUES(103,'KAVYA',   'PAPA',   '9988776655');
INSERT INTO PASSENGER VALUES(104,'ABHISHEK','SHARMA', '8899776655');
INSERT INTO PASSENGER VALUES(105,'PREETI',  'ZINTA',  '7788991234');
INSERT INTO PASSENGER VALUES(106,'ISHAN',   'KISHAN', '6677889900');


CREATE TABLE BOARDINGPASS
(
BOARDINGPASS_ID INT PRIMARY KEY,
FLIGHT_ID INT,
PASSENGER_ID INT REFERENCES PASSENGER(PASSENGER_ID),
MEAL VARCHAR(15)
);

INSERT INTO BOARDINGPASS VALUES(5001,5,101,'Gluten-free');
INSERT INTO BOARDINGPASS VALUES(5002,5,102,'Veg');
INSERT INTO BOARDINGPASS VALUES(5003,4,103,'Gluten-free');
INSERT INTO BOARDINGPASS VALUES(5004,5,104,'Gluten-free');
INSERT INTO BOARDINGPASS VALUES(5005,4,105,'Veg');
INSERT INTO BOARDINGPASS VALUES(5006,5,106,'Gluten-free')


--13.Write a SQL query to display[Cognizant Company Technical Round Interview Question]

-- The first_name and last_name and contact information of all passengers who have a
-- boarding pass for a flight ID 5 and having Gluten-free meal preference from the
-- following PASSENGER & BOARDINGPASS tables

-- Your output should have three columns as given below

--  FIRST_NAME         LAST_NAME       CONTACT

SELECT FIRST_NAME,LAST_NAME,CONTACT FROM PASSENGER AS P
INNER JOIN BOARDINGPASS AS B
ON P.PASSENGER_ID = B.PASSENGER_ID
WHERE FLIGHT_ID = 5 AND MEAL = 'GLUTEN-FREE'

SELECT * FROM PASSENGER
SELECT * FROM BOARDINGPASS