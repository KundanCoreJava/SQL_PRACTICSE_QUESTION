--1.Create a student123 table with constraints based on the following conditions.

------>After creating the table insert valid,invalid records 
--     and observe the outputs.

--SID          does not accept NULL values and duplicate values

--SNAME        does not accept nulls

--MARKS        Marks must be between 0 and 100

--MAILID       Must be unique

CREATE TABLE STUDENT123
(
    SID INT PRIMARY KEY,
    SNAME VARCHAR(30) NOT NULL,
    MARKS INT CHECK (MARKS BETWEEN 0 AND 100),
    MAILID VARCHAR(50) UNIQUE
);

INSERT INTO STUDENT123 VALUES

(102,'SHIVAM',85,'SHIVAM8789@GMAIL.COM'),
(103,'ANUSKA',56,'ANUSKA58965444@GMAIL.COM'),
(104,'AKSHAY',69,'AKSHAY7866444@GMAIL.COM'),
(105,'KHUSHI',92,'KHUSHI9789444@GMAIL.COM');

SELECT * FROM STUDENT123

--2.Create the EMP4 table with constraints based on the following conditions.

----->After creating the table insert valid, invalid records 
--     and observe the outputs.


--EMPNO      does not accept NULL values and does not allow duplicate values
--ENAME      should not be NULL

--GENDER     Must be 'M' or 'F'

--SAL        Minimum 5000 (means 5000 or above it will accept)

CREATE TABLE PRODUCTS 
(EMPNO INT PRIMARY KEY,
ENAME VARCHAR(30) NOT NULL,
GENDER CHAR CHECK(GENDER IN('M','F')),
SAL MONEY CHECK(SAL>5000));

INSERT  INTO PRODUCTS VALUES
(100,'SHIVAM','M',6000),
(101,'KUNDAN','M',700000),
(102,'KHUSHI','F',9000),
(103,'ANUSKA','F',8000),
(104,'PRIYANKA','F',6000),
(105,'GAUTAM','F',9000);


SELECT * FROM PRODUCTS 

UPDATE PRODUCTS 
SET GENDER = 'M'
WHERE EMPNO = 105

--3.Create the ACCOUNTS table with constraints based on the following conditions.

----->After creating the table insert valid, invalid records 
--     and observe the outputs.


--ACCNO       should not be NULL and should not allow duplicate values

--ACCTYPE     Must be 'S' OR 'C'

--BAL         Must be minimum 1000

CREATE TABLE ACCOUNTS
(ACCNO INT PRIMARY KEY,
ACCTYPE CHAR CHECK(ACCTYPE IN ('S','C')),
BAL MONEY CHECK(BAL >= 1000)
)


--4.Create a PRODUCTS table with constraints based on the following conditions.

-----> After creating the table insert valid,invalid records
--     and observe the outputs.

--PID          should not be NULL and should not allow duplicate values

--PNAME        does not accept NULL values

--PRICE        must be greater than 0

--CATEGORY     must be 'ELECTRONICS', 'CLOTHING', OR 'GROCERY'

CREATE TABLE PRODUCTS1
(PID INT PRIMARY KEY,
PNAME VARCHAR(30) NOT NULL,
PRICE INT CHECK (PRICE>0),
CATEGORY VARCHAR(20) CHECK(CATEGORY IN('ELECTRONICS', 'CLOTHING','GROCERY'))
);

--5.Create a EMP5 table with constraints based on the following conditions.

------>After creating the table insert valid,invalid records 
--     and observe the outputs.


--USERID       does not accept null values and duplicate values

--USERNAME     does not accept null values and duplicate values

--PWD          Password minimum 8 characters

CREATE TABLE EMP5
(
    USERID INT NOT NULL UNIQUE,
    USERNAME VARCHAR(50) NOT NULL UNIQUE,
    PWD VARCHAR(50) CHECK (LEN(PWD) >= 8)
);


--Default: if we want to provide default values into a table column
--=======  then we are using default clause.
         

--• It is used to apply default value to table column.

--• If we pass the value,it takes that value.if we don't pass the value
--  it takes default value.


--syntax:-
--======
--columnname datatype(size) default defaultvalue


--6.Create a student10 table with 5 columns and apply following constraints.

----->After creating the table insert the records and observe
--    the outputs.

--SID           should not accept duplicate values and null values
--SNAME         should not accept null values
--INAME         by default INAME is 'NARESH IT'
--CITY          by default CITY is 'HYDERABAD' 
--FEE           by default FEE is 30000

CREATE TABLE STUDENT10
(
    SID INT PRIMARY KEY,
    SNAME VARCHAR(50) NOT NULL,
    INAME VARCHAR(50) DEFAULT 'NARESH IT',
    CITY VARCHAR(50) DEFAULT 'HYDERABAD',
    FEE INT DEFAULT 30000
);