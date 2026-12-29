
--1.Establish the relationship between COURSES123 and STUDENTS123 table by using
--  Primary key, Foreign key with the following Rules.
----->After creating the tables insert the records and observe
--    the outputs.
--COURSES123

--    • cid   PRIMARY KEY

--    • cname 
--STUDENTS123 

--    • sid 

--    • sname 

--    • cid   FOREIGN KEY REFERENCING COURSES123 TABLE CID COLUMN

CREATE TABLE COURSES123
(
  CID INT PRIMARY KEY,
  CANME VARCHAR(20) NOT NULL
)
INSERT INTO COURSES123 VALUES (101, 'JAVA');
INSERT INTO COURSES123 VALUES (102, 'PYTHON');
INSERT INTO COURSES123 VALUES (103, 'DOTNET');
INSERT INTO COURSES123 VALUES (104, 'SQL');


SELECT * FROM COURSES123

CREATE TABLE STUDENTS1234
(
    SID INT,
    SNAME VARCHAR(30),
    CID INT REFERENCES COURSES123(CID)
);

INSERT INTO STUDENTS1234 VALUES (1, 'KUNDAN', 101);
INSERT INTO STUDENTS1234 VALUES (2, 'KHUSHI', 102);
INSERT INTO STUDENTS1234 VALUES (3, 'SHIVAM', 103);
INSERT INTO STUDENTS1234 VALUES (4, 'ANUSHKA', 104);

SELECT * FROM STUDENTS1234



--2.We have AUTHORS and BOOKS tables.Establish a relationship between
--  these two tables.(Murata Company Face to FACE Question) 


--Authors

--  • author_id

--  • author_name

--Books

--  • book_id

--  • book_name

--  • author_id

CREATE TABLE AUTHORS
( AUTHOR_ID INT PRIMARY KEY,
  AUTHOR_NAME VARCHAR(20) NOT NULL
)

CREATE TABLE BOOKS 
(
  BOOK_ID INT PRIMARY KEY,
  BOOK_NAME VARCHAR(20) NOT NULL,
  AUTHOR_ID INT REFERENCES AUTHORS(AUTHOR_ID)
)

SELECT * FROM BOOKS

--3.Establish the relationship between DOCTORS and PATIENTS table by using
--  Primary key and Foreign key.


--DOCTORS                                        PATIENTS
--=======                                        ==========
--    PK                                                                FK
-- DOCTORID     DNAME    SPECIALTY                PATIENTID    PNAME    DOCTORID 

CREATE TABLE DOCTORS
(
 DOCTOR_ID INT PRIMARY KEY,
 DBANME VARCHAR(20),
 SPECIALTY VARCHAR(20)
)

CREATE TABLE PATIENTS
( 
  PATIENTID INT PRIMARY KEY,
  PNAME VARCHAR(20),
  DOCTOR_ID INT REFERENCES DOCTORS(DOCTOR_ID)
)

SELECT * FROM PATIENTS


--4.Create the EMP5 table with the following columns.Choose suitable constraints at the time 
--  of table creation itself and use all constraints.
--(SQL SERVER MOCK INTERVIEW QUESTION & SELECTSYS COMPANY INTERVIEW QUESTION)


--NOTE:-just create the table with constraints.No need to insert records.



--   EMPNO      ENAME      SAL      MGRNO      AGE      ADDRESS     PHONO

CREATE TABLE EMP45
(
  EMPNO INT PRIMARY KEY,
  ENAME VARCHAR(20) NOT NULL,
  SAL MONEY CHECK(SAL>=0),
  MGRNO INT REFERENCES EMP45,
  AGE INT CHECK(AGE>=18),
  ADDRESS VARCHAR NOT NULL,
  PHONO INT CHECK(LEN(PHONO)=10) NOT NULL UNIQUE,
)