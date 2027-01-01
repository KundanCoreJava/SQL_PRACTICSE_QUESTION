-- *
--*1*Write a query to display the employee names and their manager names
-- * from emp table by using self join.(V.V.I.M.P)

SELECT E.ENAME AS EMPLOYEE_NAME,
M.ENAME AS MANAGER_NAME
FROM EMP E
INNER JOIN EMP M
ON E.MGR = M.EMPNO;

-- *
--*2*Write a query to display the employees who are reporting to BLAKE 
-- *  as their manager from emp table by using self join.
--ANS:-

SELECT E.ENAME AS EMPLOYEE_NAME,
M.ENAME AS MANAGER_NAME
FROM EMP E
INNER JOIN EMP M
ON E.MGR = M.EMPNO
WHERE M.ENAME = 'BLAKE'

-- *
--*3*Write a query to display the employees who are getting more salary than their
-- *  manager salary from emp table by using self join.[SECURESPUNK & ADKI COMPANY]

SELECT E.ENAME AS EMPLOYEE_NAME,
E.SAL AS EMPLOYEE_SALARY,
M.ENAME AS MANAGER_NAME,
M.SAL AS MANAGER_SALARY
FROM EMP E
INNER JOIN EMP M
ON E.MGR = M.EMPNO
WHERE E.SAL > M.SAL;

--4.Write a query to display the manager name of BLAKE from emp table 
--  by using self join.

SELECT E.ENAME AS EMPLOYEE_NAME,
       M.ENAME AS MANAGER_NAME
FROM EMP E
INNER JOIN EMP M
ON E.MGR = M.EMPNO
WHERE E.ENAME = 'BLAKE';


SELECT * FROM EMP
