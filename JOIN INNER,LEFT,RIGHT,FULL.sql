 CREATE TABLE DEPARTMENTS 
(
    DEPTNO INT PRIMARY KEY,           
    DNAME VARCHAR(10)        
);

INSERT INTO DEPARTMENTS VALUES 
(10, 'HR'),
(20, 'IT'),
(40, 'FINANCE');



CREATE TABLE EMPLOYEES
(
    EMPNO INT PRIMARY KEY,             
    ENAME VARCHAR(10),          
    DEPTNO INT REFERENCES DEPARTMENTS(DEPTNO)  
);

INSERT INTO EMPLOYEES VALUES 
(1, 'KIRAN',   10),
(2, 'GOWTHAM', 20),
(3, 'SURYA',   NULL),    
(4, 'ANUSHKA', 20);

--1.Write a query to display the employee details and their corresponding department details
--  from EMPLOYEES,DEPARTMENTS tables.

SELECT * FROM EMPLOYEES AS E
INNER JOIN DEPARTMENTS AS D
ON E.DEPTNO = D.DEPTNO

--2.Write a query to display all employees and all departments from 
--  EMPLOYEES,DEPARTMENTS tables.

SELECT * FROM EMPLOYEES AS E
FULL JOIN DEPARTMENTS AS D
ON E.DEPTNO = D.DEPTNO

--3.Write a query to display all employees and their corresponding departments
--  EMPLOYEES,DEPARTMENTS tables.

SELECT E.ENAME, D.DNAME FROM EMPLOYEES AS E
LEFT JOIN DEPARTMENTS AS D
ON E.DEPTNO = D.DEPTNO

--4.Write a query to display all departments and their corresponding employees from 
--  EMPLOYEES,DEPARTMENTS tables.

SELECT * FROM EMPLOYEES AS E
RIGHT JOIN DEPARTMENTS AS D
ON E.DEPTNO = D.DEPTNO

CREATE TABLE COURIER 
(
    COURIER_ID VARCHAR(10) PRIMARY KEY,
    FROM_ADDRESS VARCHAR(10),
    TO_ADDRESS VARCHAR(15),
    BOOKING_DATE DATE
);

INSERT INTO COURIER VALUES
('C101', 'Hyderabad', 'Chennai',   '2024-01-05'),
('C102', 'Bangalore', 'Hyderabad', '2024-01-02'),
('C103', 'Chennai',   'Bangalore', '2024-01-15'),
('C104', 'Pune',      'Mumbai',    '2024-02-18');



CREATE TABLE COURIER_STATUS 
(
    COURIER_ID varchar(10),
    STATUS VARCHAR(10),
    ACTUAL_DELIVERED_DATE DATE,
    FOREIGN KEY(COURIER_ID) REFERENCES COURIER(COURIER_ID)
);

INSERT INTO COURIER_STATUS VALUES
('C101', 'Delivered', '2024-01-10'),
('C102', 'In Transit', NULL),
('C103', 'Delivered', '2024-01-20'),
('C104', 'Delivered', '2024-02-22');


--5.Write a query to display the courier details such as COURIER_ID, FROM_ADDRESS, TO_ADDRESS
--  and the STATUS of the couriers delivered in the month of 'JANUARY'.

--Sort the records based on to_address in ascending order.[accenture Technical Round Interview Question]

SELECT C.COURIER_ID,C.FROM_ADDRESS,C.TO_ADDRESS,S.STATUS FROM COURIER  AS C
INNER JOIN COURIER_STATUS AS S
ON C.COURIER_ID = S.COURIER_ID
WHERE S.STATUS = 'DELIVERED' AND MONTH(ACTUAL_DELIVERED_DATE)=1
ORDER BY TO_ADDRESS ASC
                 --OR
SELECT C.COURIER_ID,C.FROM_ADDRESS,C.TO_ADDRESS FROM COURIER  AS C
INNER JOIN COURIER_STATUS AS S
ON C.COURIER_ID = S.COURIER_ID
--WHERE  MONTH(ACTUAL_DELIVERED_DATE)=1
ORDER BY TO_ADDRESS ASC



--6.Describe in these two tables what is output of inner join,left outer 
--  join,right outer join,full outer join.

--NOTE:- Guess the output in all cases without executing the queries.


--SQL> select * from test10;

--        SNO
--    ----------
--         1
--         1


--SQL> select * from test20;

--        SNO
--    ----------
--         1 
--         1
--         1



CREATE TABLE TEST10
(ID INT)
INSERT INTO TEST10 VALUES
(1),
(1)

CREATE TABLE TEST20
(ID INT)
INSERT INTO TEST20 VALUES
(1),
(1),
(1)




        --INNER JOIN
SELECT * FROM TEST10 AS T1
INNER JOIN TEST20 AS T2
ON T1.ID = T2.ID

         --LEFT JOIN
SELECT * FROM TEST10 AS T1
LEFT JOIN TEST20 AS T2
ON T1.ID = T2.ID


        --RIGHT JOIN
SELECT * FROM TEST10 AS T1
RIGHT JOIN TEST20 AS T2
ON T1.ID = T2.ID


      --FULL JOIN
SELECT * FROM TEST10 AS T1
FULL JOIN TEST20 AS T2
ON T1.ID = T2.ID




              
	SELECT * FROM COURIER 
	SELECT * FROM COURIER_STATUS