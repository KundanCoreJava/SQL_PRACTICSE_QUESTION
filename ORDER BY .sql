--create table emp666
--(
--empid int,
--emp_first_name varchar(10),
--emp_last_name varchar(10),
--birthdate date
--);

--insert into emp666 values(1,'john','doe','1985-04-23');
--insert into emp666 values(2,'jill','davis','1999-06-15');
--insert into emp666 values(3,'jack','johnson','1992-10-25');
--insert into emp666 values(4,'james','willson','1983-09-12');


--CREATE TABLE FLIGHTS
--(
--FLIGHT_ID INT ,
--DEPARTURE_DATE DATE,
--DEPARTURE_TIME TIME,
--FLIGHT_FROM VARCHAR(20),
--FLIGHT_TO  VARCHAR(10)
--);


--INSERT INTO FLIGHTS VALUES(101, '2024-02-05', '08:30:00', 'New York',     'London');
--INSERT INTO FLIGHTS VALUES(102, '2024-02-07', '12:15:00', 'Paris',        'Berlin');
--INSERT INTO FLIGHTS VALUES(103, '2024-02-08', '15:00:00', 'Los Angeles',  'Tokyo');
--INSERT INTO FLIGHTS VALUES(104, '2024-02-09', '10:45:00', 'Chicago',      'Toronto');
--INSERT INTO FLIGHTS VALUES(105, '2024-02-10', '18:00:00', 'San Francisco', 'Sydney');


--1.Write a query to display employee names and salaries,sorted by salary 
--  in descending order from EMP table.

SELECT ENAME,SAL FROM EMP
ORDER BY SAL DESC

--2.Write a query to display all employee names in alphabetical order
--  from EMP table.

SELECT ENAME FROM EMP
ORDER BY ENAME ASC

--3.Write a query to display the all employee records and arrange them 
--  according to seniority from EMP table.

SELECT HIREDATE FROM EMP
ORDER BY HIREDATE ASC

--4.Write a query to display employee records in ascending order by department number. 
--  If multiple employees belong to the same department, sort them by salary in descending 
--  order within the department.

SELECT * FROM EMP
ORDER BY DEPTNO ASC, SAL DESC

--5.Write an SQL query to display FirstName,LastName and Age from the 
--  emp444 table for all users who are above the age of 25 
--  order by ID in ascending order.

-- Your output should look like the following[HELICAL SOLUTION PVT.LTD COMPANY INTERVIEW QUESTION]

SELECT FIRSTNAME,LASTNAME,AGE FROM EMP444
WHERE AGE > 25
ORDER BY ID ASC


--6.Write the query to display the emp_first_name and emp_last_name as emp_fullname and 
--  year of birth and sort them based on their descending age.[INTERVIEW TECHICAL ROUND QUESTION]

SELECT EMP_FIRST_NAME ,EMP_LAST_NAME,CONCAT(EMP_FIRST_NAME,' ',EMP_LAST_NAME) AS EMP_FULLNAME, YEAR(BIRTHDATE) AS YEAR
 FROM EMP666
 ORDER BY YEAR(BIRTHDATE)  ASC

-- 7.Write an SQL query to display:[Cognizant Company Interview Question]

--The flight_id, departure_date, departure_time, departure_location and destination
--of flights departing after'2024-02-06'.Sort the result by departure time 
--in ascending order.

SELECT FLIGHT_ID, DEPARTURE_DATE, DEPARTURE_TIME   FROM FLIGHTS;
SELECT * FROM FLIGHTS;


