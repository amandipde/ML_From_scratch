-- creation of DB
CREATE DATABASE DB_ONLINE
USE DB_ONLINE
GO -- EXECUTE THE BRANCH
------------------------
TYPE OF COMMAND:
I) DDL COMMAND (DATA DEFINATION LANGUAGE)
II) DQL (DATA QUERY LANGUAGE) 
III) DML (DATA  MANIPULATION LANGUAGE)
IV) DCL (DATA CONTROL LANGUAGE) 

1) DDL:
    A) CREATE
    TABLE --> 
    LIKE E ID , E NAME, AGE,
    1. A DE , 20
    -- TO CREATE A TABLE 
    CREATE TABLE EMPLOYEE(
        EMPLOYEEID INTEGER,
        EMPLOYEENAME VARCHAR(50),
        AGE INTEGER,
    )
    B)ALTER 
    C)DROP

II) SELECT *  FROM EMPLOYEE --  SEE THE TABLE

-- Create a student table 
CREATE TABLE STUDENT(
    StudentID INTEGER,
    Name VARCHAR(50),
    Address1 VARCHAR(500),
    City VARCHAR(100),
)
SELECT * from STUDENT
SELECT City FROM STUDENT

-- Write a query to add a new column in STUDENT
ALTER TABLE STUDENT ADD RollNo INTEGER
ALTER TABLE STUDENT ALTER COLUMN RollNo VARCHAR(20)
--- Drop a column 
ALTER TABLE STUDENT DROP COLUMN City
---  Remove any object from DB
DROP TABLE STUDENT

SELECT * FROM sys.tables -- check all tables

--- DML----
SELECT * FROM STUDENT
INSERT INTO STUDENT(StudentID, Name, Address1)
VALUES(1, 'AMAN', 'Bankura')

INSERT INTO STUDENT(StudentID, Name, Address1)
VALUES(2, 'Suman', 'Bankura')


-- Write a query to apply a filter 
SELECT * from STUDENT WHERE StudentID=1 

-- write a query to update address to kolkata?
UPDATE STUDENT SET Address1='KOLKATA' 
-- UPDATE WHERE 
UPDATE STUDENT SET Name ='Pradip' WHERE StudentID=1  
-- UPDATE 2 
UPDATE STUDENT SET Name ='Pradip', RollNo=1 WHERE StudentID=1  

-- DELETE 
DELETE FROM STUDENT WHERE StudentID=2 
-- Delete All the data from table
DELETE FROM STUDENT
--*************
DATA TYPE:

a) - Numeric:
    a)TINYINT (0,255)
    b)SMALLINT (-32,768 to 32,767)
    c)INTEGER
    d)BIGINT
    e)DECIMAL (-10^38 + 1 <-> 10^38 -1)
    f)     
CREATE TABLE TinyintTest(
    ID TINYINT
)
SELECT * from TinyintTest
INSERT INTO TinyintTest (ID) VALUES(100)
INSERT INTO TinyintTest (ID) VALUES(-256)
INSERT INTO TinyintTest (ID) VALUES(-10)

-- create a Table Assignment

CREATE TABLE employees(
    emp_id TINYINT,
    emp_name VARCHAR(50),
    department VARCHAR(500),
    salary INTEGER
)
SELECT * from employees
INSERT INTO employees
VALUES
    (101, 'John', 'IT', 60000),
    (102, 'Sara', 'HR', 45000),
    (103, 'Mike', 'Finance', 45000);
UPDATE employees SET salary=50000 WHERE emp_name='Sara' 

DELETE FROM employees WHERE emp_id=103

------- Decimal Datatype---
Decimal (p,s)
p -> total length
s -> how many number after decimal places 

DECIMAL(5,2)
    Total length = 5
    After decimal = 2
    Before Decimal = 5-2 = 3



CREATE TABLE DECIMAL_test(
    Price DECIMAL(5,2)
)
INSERT INTO DECIMAL_test VALUES (1234.1)
INSERT INTO DECIMAL_test VALUES (0.1)
INSERT INTO DECIMAL_test VALUES (0.345)
INSERT INTO DECIMAL_test VALUES (123.368)
SELECT * from DECIMAL_test

---- STRING---
  a) CHAR -- max 8000
  b) VARCHAR -- max 8000

  CREATE TABLE CHAR_test(
    Name CHAR(10)
)
INSERT INTO CHAR_test VALUES ('Sahil')
-- Fix data type ; add blank space at the end
INSERT INTO CHAR_test VALUES ('Sahil        ')
INSERT INTO CHAR_test VALUES ('tomlukhhffffffffffff')

SELECT * from CHAR_test
---VARCHAR (not a fixed data type 
---does not include black space at the end)

VARCHAR (MAX) -- accept upto 2 GB data

----DATE:
    (a) DATE
    (b) DATETIME --'yyyy--mm--dd hh:mm;sec.ms' 
    (C) TIME

  CREATE TABLE DATE_test(
  OrderID INT,
  OrderDate DATE
  )
INSERT INTO DATE_test VALUES (1, '2026-05-24')
INSERT INTO DATE_test VALUES (2, '2026-05-24 12:54:31.31')
SELECT * from DATE_test

CREATE TABLE DATETIME_test(
OrderID INT,
OrderDate DATE,
OrderTime TIME,
OrderDateTime DATETIME
)

INSERT INTO DATETIME_test VALUES (1, '2026-05-24', '08:03:03.432', '')
INSERT INTO DATETIME_test VALUES (2, '2026-05-24', 
'2026-05-24 08:03:03.432', '2026-05-24 08:03:03.432')
SELECT * from DATETIME_test

ALTER TABLE DATETIME_test ADD DateWithTimeZone DATETIMEOFFSET
SELECT SYSDATETIMEOFFSET() --AT TIME ZONE 'India Standard Time'
SELECT * from DATETIME_test
---****************
Constraints---> rule used to apply on the table

TYPE OF CONSTRAINTS
 a) NOT NULL
 b) UNIQUE
 c) DEFAULT
 d) CHECK
 E) PRIMARY 
 F) FOREIGN

CREATE TABLE  StudentInfo(
    StudentID INT NOT NULL,
    StudentName VARCHAR(100), 
)

INSERT INTO StudentInfo(StudentID, StudentName) 
VALUES (NULL, 'SAHIL')
INSERT INTO StudentInfo(StudentName) 
VALUES ('SAHIL')

SELECT * from StudentInfo
------UNIQUE
CREATE TABLE  StudentInfo1(
    StudentID INT UNIQUE NOT NULL,
    StudentName VARCHAR(100) UNIQUE, 
)
--DROP TABLE StudentInfo1
INSERT INTO StudentInfo1(StudentID, StudentName) 
VALUES (1, 'SAHIL')
INSERT INTO StudentInfo1(StudentID, StudentName) 
VALUES (1, 'SA')
INSERT INTO StudentInfo1(StudentID, StudentName) 
VALUES (NULL, 'SAM')
SELECT * from StudentInfo1
-- CHECK
CREATE TABLE  VoterInfo(
    VoterID INT,
    VoterName VARCHAR(100),
    VoterAge INT CHECK (VoterAge >= 18) CHECK (VoterAge <= 120)
) 
INSERT INTO VoterInfo(VoterAge) 
VALUES (20)
SELECT * from VoterInfo
-- Default-----
CREATE TABLE  VoterInfo1(
    VoterID INT,
    VoterName VARCHAR(100),
    VoterAge INT CHECK (VoterAge >= 18),
    Loc VARCHAR(50) DEFAULT ('India'),
) 

INSERT INTO VoterInfo1(VoterID, VoterName, VoterAge) 
VALUES (1, 'AMAN', 32)

INSERT INTO VoterInfo1(VoterID, VoterName, VoterAge, Loc) 
VALUES (2, 'AMANDIP', 32, NULL)

ALTER TABLE VoterInfo1 ADD CONSTRAINT CHECK_VOTERID CHECK(VoterID >1)
ALTER TABLE VoterInfo1 ADD CONSTRAINT DF_NAME DEFAULT 'SAHIL' FOR VoterName

SELECT * from VoterInfo1 
--****************
PRIMARY (NOT NULL + UNIQUE)
CREATE TABLE  VoterInfo2(
    VoterID INT PRIMARY KEY, -- UNIQUE AND NOT NULL
    VoterName VARCHAR(100),
    VoterAge INT CHECK (VoterAge >= 18)
) 

INSERT INTO VoterInfo2(VoterID, VoterName, VoterAge) 
VALUES (1, 'AMAN', 32)

INSERT INTO VoterInfo2(VoterID, VoterName, VoterAge) 
VALUES (2, 'AMANDIP', 36)

INSERT INTO VoterInfo2(VoterID, VoterName, VoterAge) 
VALUES (2, 'AMANDIPDE', 36)

INSERT INTO VoterInfo2(VoterID, VoterName, VoterAge) 
VALUES (3, 'SOMA', 36)

ALTER TABLE VoterInfo2 ALTER VoterName VARCHAR(100) NOT NULL 
SELECT * from VoterInfo2
-- ON A SINGLE TABLE ONLY ONE PRIMARY KEY IS ALLOWED
-- 
OPERATOR----------- 
= , !=, IN ()

SELECT * FROM VoterInfo2 WHERE VoterID=1

IN OPERATOR-----
SELECT * FROM VoterInfo2 WHERE VoterID IN(1,3)

SELECT * FROM VoterInfo2 WHERE VoterID != 2

----WRITE A QUERY  TO EXCLUDE 3,6
SELECT * FROM VoterInfo2 WHERE VoterID NOT IN (0,1)
--********************* 
--AND OR
SELECT * FROM VoterInfo2 WHERE VoterID != 2 AND VoterAge > 32

SELECT * FROM VoterInfo2 WHERE VoterID != 2 OR VoterAge > 32
--- BETWEEN---
BETWEEN (>=1, <= 50)
SELECT * FROM VoterInfo2 WHERE VoterAge  BETWEEN 30 AND 36

-- LIKE OPERATOR--
-- FIRSTNAME STARTS WITH A
SELECT * FROM VoterInfo2 WHERE  VoterName LIKE 'A%'


SELECT * FROM VoterInfo1
SELECT * FROM VoterInfo2

--**********
JOIN
    (A) INNER JOIN
    (B) LEFT JOIN
    (C) RIGHT JOIN
    (D) FULL OUTER JOIN
    (E) CROSS JOIN

INNER JOIN --> THIS WILL RETURN RECORD PRESENT IN BOTH TABLE
FROM VoterInfo1 

------------------30 th May-----

CREATE TABLE  EmployeeDetails(
    EmployeeID INT,
    FIRSTName VARCHAR(100),
    LASTName VARCHAR(100),
    AGE INT,
    Salary INT,
    DOB DATE,
    Gender VARCHAR(5),
    DepartmentID INT
) 

CREATE TABLE  Department(
    DepartmentID INT,
    DepartmentName VARCHAR(100)
) 
INSERT INTO Department (DepartmentID, DepartmentName) VALUES
(10, 'Human Resources'),
(20, 'Engineering'),
(30, 'Marketing'),
(40, 'Finance'),
(50, 'Sales'); -- No employees are assigned here yet



INSERT INTO EmployeeDetails (EmployeeID, FirstName, LastName, Age, Salary, DOB, Gender, DepartmentID) VALUES
(1, 'John', 'Doe', 34, 75000, '1992-05-14', 'M', 20),
(2, 'Jane', 'Smith', 28, 68000, '1998-09-22', 'F', 10),
(3, 'Michael', 'Brown', 45, 95000, '1981-02-03', 'M', 20),
(4, 'Emily', 'Davis', 31, 62000, '1995-11-30', 'F', 30),
(5, 'David', 'Wilson', 39, 88000, '1987-07-19', 'M', 40),
(6, 'Sarah', 'Miller', 25, 55000, '2001-04-12', 'F', NULL), -- Employee with no department
(7, 'James', 'Taylor', 50, 110000, '1976-12-05', 'M', NULL); -- Employee with no department

SELECT * FROM EmployeeDetails
SELECT * FROM Department




LEFT JOIN:
 -- RETURN ALL DATA FROM LEFT TABLE AND MATCHING RECORD 
SELECT 
VoterInfo2.VoterID, VoterInfo2.VoterName, VoterInfo1.Loc 
FROM 
VoterInfo1 
LEFT JOIN VoterInfo2
ON VoterInfo1.VoterID = VoterInfo2.VoterID


-------Few Questions----
(a) Write a query to display EmployeeID, FirstName, LastName 
and DepartmentID for all the employees whose department exists in the 
Department  Table.   
-----
SELECT 
    E.EmployeeID, 
    E.FirstName, 
    E.LastName, 
    E.DepartmentID
FROM EmployeeDetails E
INNER JOIN Department D 
ON E.DepartmentID = D.DepartmentID;
(b)



-------
FULL OUTER JOIN --
 (LEFT + RIGHT)


-------
CROSS JOIN-- (ONE FROM TABLE 1 TO ALL FROM TABLE 2)









--------------Function--------
Function is a SQL server object used to solve the dedicated task.
Two Types ---
a) System define function 
b) User defined function 

A)) System Define 
  * STRING CATEGORY
  i) UPPER()
  ii) LOWER()
  iii) LTRIM()
  iv) RTRIM()
  v) TRIM()
  vi) REPLACE()
  vii) SUBSTRING()
  viii) REVERSE()
  ix)LEN()  
---
SELECT UPPER('Sahil')

SELECT 
    FirstName,
    UPPER(FirstName)
FROM EmployeeDetails;

SELECT 
    FirstName,
    UPPER(FirstName)
FROM EmployeeDetails where FirstName='John' # for a particular

Similarly for LOWER()


UPDATE EmployeeDetails SET FirstName=UPPER(FirstName) - UPDATE A TABLE

------
if we have '   Sahil'
LTRIM() -> used to remove the leading Space

SELECT '  Sahil'
SELECT LTRIM ('    Sahil')

SELECT LTRIM(FIRSTName) FROM EmployeeDetails
Similarly fro RTRIM() remove space from Right

if we have space form left and right use nested Function
SELECT  RTRIM(LTRIM('   Sahil   '))  

or 
TRIM will remove the space form Both Side leading and right 

SELECT TRIM('   Sahil       ')
----
REPLACE() function
This function accept three parameters;
a) ColumnName/Data
b) value which want to replace
c) new value

Select REPLACE('chandan', 'd', 'a')

Write a query to replace 'ra' with v from FirstName (EmployeeDetails)?
SELECT FIRSTName,
REPLACE(FirstName, 'ra', 'v') FROM EmployeeDetails 
---
REVERSE()
SELECT REVERSE('100000')
LEN()
SELECT LEN(' 10 0000 ') --> SPACE AT THE RIGHT IS NOT COSIDEREDE
SPACE AT THE BEGINNING OR AT THE MIDDLE WILL BE CONSIDERED 
----
SUBSTRING()
 THIS ALSO ACCEPT 3 PARAMS 
 1) ColumnName
 2) Strating poisition 
 3) Length  

SELECT SUBSTRING('Sahil', 1, 3)  
SELECT SUBSTRING('Sahil', 2, 2)  
Write a query to display 2nd and 3rd letter from FirstName?
SELECT FIRSTName,
SUBSTRING(FirstName, 2,2) FROM EmployeeDetails 

'sAhil'--> 'Sahil'
SELECT UPPER(SUBSTRING('sAhil',1,1)) + LOWER(SUBSTRING('sAhil', 2
,LEN('sAhil') -1))

-----
DATE --> 
 a) DAY()
 b) MONTH()
 c) YEAR()
 d) DATEADD()
 e) DATEDIFF()
 g) DATENAME()

 'yyyy-mm-dd'
SELECT * FROM EmployeeDetails
SELECT DOB,
DAY(DOB) 
FROM EmployeeDetails
-- Similarly 
for MONTH() and YEAR()
--
DATEADD()
 3 params
  1)
    a) dd-- dy
    b) mm --mnth
    c) yy -- year--
  2) number of days/month/year 
  3) -Datevalue/column name  
SELECT DATEADD(dd, 30,'2026-05-14')
SELECT DATEADD(yy,2,'2026-01-03')

write a query to add two months?
SELECT DATEADD(mm,2,'2026-01-03')
write a query to add 10 days, 3 months, 4 year
SELECT DATEADD(yy,4,DATEADD(mm,3,(DATEADD(dd,10,'2026-01-01'))))
-- 31st may----------

DATEDIFF -- 3 PARAMS 
    A)INTERVAL 
        dd
        mm
        yy
    B) Startdate 
    C) Enddate     
SELECT DATEDIFF(dd, '2001-10-01', '2023-10-01')
SELECT DATEDIFF(mm, '2001-10-01', '2001-15-01')
------
DATENAME()
    weekday
SELECT DATENAME(mm,'2026-05-01')
SELECT DOB, DATENAME(mm,DOB),DATENAME(weekday,DOB) FROM EmployeeDetails
------
MATHEMATICAL Function:
        a)POWER()
        b)SQRT()
        c)ABS()
        d)FLOOR()
        e)CEILING()

SELECT POWER(2,3)
SELECT SQRT(4)
SELECT ABS(-4)
SELECT FLOOR(4.1)
SELECT FLOOR(-4.1) --nearest smallest int
SELECT CEILING(4.1) -- nearest largest int
SELECT CEILING(-4.1) -- nearest largest int

---Assignments

a) 
SELECT * from EmployeeDetails
SELECT * from Department

a) Display EmployeeID, full name, Salary, and DepartmentName for all employees. Show only employees who belong to
  the Engineering or Finance department?
SELECT 
    e.EmployeeID, 
    CONCAT(e.FirstName, ''  ,e.LastName) AS FullName,
    e.Salary, 
    d.DepartmentName
FROM 
    EmployeeDetails e
INNER JOIN 
    Department d ON e.DepartmentID = d.DepartmentID
WHERE 
    d.DepartmentName IN ('Engineering', 'Finance');

b) Display each employees EmployeeID, their full name in UPPERCASE, first 3 characters of LastName, and the length
  of their FirstName. Also create an email in format: firstname.lastname@company.com (all lowercase)?

SELECT 
    e.EmployeeID, 
    UPPER(CONCAT(e.FirstName, ''  ,e.LastName)) AS FullName,
    SUBSTRING(LastName, 1,3) as FirstThree,
    LEN(FIRSTName) as FirstLength,
    LOWER(CONCAT(FirstName,'.',LastName,'@company.com'))
FROM EmployeeDetails e

c) Display each employees name, DOB, their Age (in years), the Month name they were born in, and how many days
  until their next birthday from today (2026-05-31).

SELECT 
    UPPER(CONCAT(e.FirstName, ''  ,e.LastName)) AS FullName,
    e.DOB,
    DATEDIFF(yy,e.DOB,GETDATE()) as AgeInyear,
    DATENAME(mm,e.DOB),

    DATEDIFF(dd,CAST('2026-05-31' AS DATE),
    CASE WHEN  DATEADD(yy,DATEDIFF(yy,DOB,CAST('2027-01-01' AS DATE))-1,dob)  > '2026-05-31' 
    THEN  DATEADD(yy,DATEDIFF(yy,DOB,CAST('2027-01-01' AS DATE))-1,dob) 
    ELSE
    DATEADD(yy,   DATEDIFF(yy,DOB,CAST('2027-01-01' AS DATE))   ,dob) END )
FROM EmployeeDetails e

SELECT DATEADD(yy,1,'2026-01-03')

--- try
SELECT   
    REPLACE(DOB,SUBSTRING(DOB,1,4),'2026')
FROM EmployeeDetails e

-------
AGGREGATE Function -- ONE VALUE AS OUTPUT
    A) MAX()
    B) MIN()
    C) COUNT() -- COUNT THE NUMBER OF ROWS
    D) AVG()
    E) SUM()
SELECT * FROM EmployeeDetails  
SELECT * FROM Department
SELECT MIN(Salary) FROM EmployeeDetails
SELECT AVG(Salary) FROM EmployeeDetails --ALWAYS INT
SELECT SUM(Salary)/COUNT(*) FROM EmployeeDetails


SELECT COUNT(*) FROM EmployeeDetails --COUNT ALL
SELECT COUNT(DepartmentID) FROM EmployeeDetails -- COUNT ONLY NON NULL

AGGREGATE FUNCTION AND A COLUMN ALWAYS GIVES ERROR--- UNTIL YOU GROUP BY
DEPARTNAMEWISE MAX SALARY?
SELECT 
DepartmentID,
MAX(Salary)  
FROM EmployeeDetails
GROUP BY DepartmentID
--
SELECT 
    d.DepartmentName,
    MAX(e.Salary) AS MaxSalary,
    MIN(e.Salary) AS MinSalary,
    AVG(e.Salary) AS AvgSalary,
    SUM(e.Salary) AS TotSalary,
    Count(*) as ECount 
FROM 
    EmployeeDetails e
INNER JOIN 
    Department d ON e.DepartmentID = d.DepartmentID
GROUP BY 
    d.DepartmentName
-----------------------
---- HAVING----
AGGREGATE function in where clause not apply 
SELECT 
    d.DepartmentName,
    Count(*)  as EmployeeCount
FROM 
    EmployeeDetails e
INNER JOIN 
    Department d ON e.DepartmentID = d.DepartmentID
GROUP BY 
    d.DepartmentName
HAVING COUNT(*) >= 2

-----------------SORTING------
SELECT * FROM EmployeeDetails ORDER by Salary DESC
SELECT * FROM EmployeeDetails ORDER by Salary ASC
------WindoW Function
    A) ROW_NUMBER()
    B) RANK()
    C) DENSE_RANK()
    D) NTILE()

SELECT 
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS ROWID,
    *
FROM 
    EmployeeDetails; -- GENERATE A SEQUENCE

-- RANK() -- SAME 

INSERT INTO EmployeeDetails (EmployeeID, FirstName, LastName, Age, Salary, DOB, Gender, DepartmentID) VALUES
(8, 'DEP', 'Doe', 34, 75000, '1992-05-14', 'M', 20),
(9, 'HAL', 'Smith', 28, 68000, '1998-09-22', 'F', 10),
(10, 'SUP', 'Brown', 45, 95000, '1981-02-03', 'M', 20),
(11, 'HUP', 'Davis', 31, 62000, '1995-11-30', 'F', 30)

SELECT 
    RANK() OVER (ORDER BY Salary DESC) AS RANKID,
    *
FROM 
    EmployeeDetails -- GENERATE A SEQUENCE

--DENSERANK -- WILL NOT SKIP NUMBER WHILE RANKING

SELECT 
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS DENSE_RANKID,
    *
FROM 
    EmployeeDetails -- GENERATE A SEQUENCE
--------------------6 th jun
NTILE---

NTILE(5) we want to create 5 gropus 

if table has 10 entries ; 1/5 = 2 entry in each group

SELECT
NTILE(5) OVER(ORDER BY SALARY DESC), *
FROM EmployeeDetails

-- IF TOTAL ENTRIES IS ODD THEN ; FIRST ONE WILL HAVE + 1
LIKE FIRST ONE HAVE 3 AND OTHER WILL BE 2 --> GR1 -> 3; GR2-> 2
--***********************
USER DEFINED FUNCTION
    TWO CATEGORY
    A) SCALAR FUNCTION: these functions will only return single value
    B) TABLE VALUED FUNCTION 
SYNTAX:
CREATE FUNCTION function_name
(
@parametername1 data_type,
@parametername2 data_type,
)
RETURNS DATATYPE
AS 
BEGIN
---> we write our sql logic
END
Write a function which will will accept a emplyeeid and returns a salary?
CREATE FUNCTION udf_get_employee_salary
(
@EmployeeID INT   
)
RETURNS INT 
AS 
BEGIN
    DECLARE @Salary INT; --> variable
    
    SELECT @Salary = e.Salary
    FROM EmployeeDetails e
    WHERE EmployeeID =@EmployeeID

    RETURN @Salary
END;
GO
SELECT * FROM EmployeeDetails
SELECT * FROM Department
--- DROP FUNCTION dbo.udf_get_employee_salary;

SELECT dbo.udf_get_employee_salary(1)

Q) Write a function which will accept a DepartmentName and return max salary from that department?
CREATE FUNCTION udf_get_max_salary_by_DepartmentName
(
@DepartmentName VARCHAR(100)
)
RETURNS INT
AS
BEGIN
    DECLARE @MAXSalary INT;

    SELECT @MAXSalary = MAX(e.Salary)
    FROM EmployeeDetails e
    INNER JOIN 
    Department d ON e.DepartmentID = d.DepartmentID
    WHERE d.DepartmentName = @DepartmentName
    RETURN @MAXSalary
END;
--DROP FUNCTION dbo.udf_get_max_salary_by_DepartmentName;
SELECT dbo.udf_get_max_salary_by_DepartmentName('Engineering')
Q) 
--------
TABLE VALUED FUNCTION------ 
SYNTAX:
CREATE FUNCTION FUNCTION_NAME
(
    @parametername DATATYPE
)
RETURNS TABLE
AS 
RETURN
 ---
END 

Q) Write a fucntion to display all the employee info who is working wih department 'HR'?

CREATE FUNCTION udf_get_employeeInfoByDepartment
(
    @DepartmentID INT
)
RETURNS TABLE
AS 
RETURN
(
 SELECT e.*, d.DepartmentName
    FROM EmployeeDetails e
    INNER JOIN Department d ON e.DepartmentID = d.DepartmentID
    WHERE e.DepartmentID = @DepartmentID
);

SELECT * FROM dbo.udf_get_employeeInfoByDepartment(20)-- or 
-- SELECT EmployeeID, FIRSTName FROM dbo.udf_get_employeeInfoByDepartment(20
--******************
STORE PROCEDURE --->
-- Function will not perform DML or DDL operation
-- This is sql server object which will perform any activity 
--or operation which we defined int code 
SYNTAX:
CREATE PROCEDURE Procedure_Name
(
    @parametername1 DATATYPE
    @parametername2 DATATYPE
)
AS 
BEGIN
    ---
END
Q) Write a PROCEDURE which will accept a below info from the user and 
insert the data into employeedeatils table:
    a) EmployeeID
    b) FirstName
    c) LastName
    d) salary

--usp --> user store procedure
CREATE PROCEDURE usp_Insert_employeeData
(
    @EmployeeID INT,
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @salary INT
) 
AS 
BEGIN
    INSERT INTO EmployeeDetails(EmployeeID, FirstName, LASTName, Salary)
    VALUES(@EmployeeID, @FirstName, @LastName, @Salary)
END;      

EXECUTE usp_Insert_employeeData 200, 'Divya','Ganga',20000

SELECT * FROM EmployeeDetails
Q) Write a procedure which will accept a EmployeeID and Delete a data for that Employee?

CREATE PROCEDURE usp_delete_employeeData
(
    @EmployeeID INT
) 
AS 
BEGIN
    DELETE FROM EmployeeDetails WHERE EmployeeID=@EmployeeID
END;

EXECUTE usp_delete_employeeData 200

Q)IF 



END

END





Q) Write a procedure which will accept below parameter and perform insert-update:
insert -- when employeeid is not exists in our emplyee table
update --> when employeeid is already exits

CREATE PROCEDURE usp_Upsert_Employeeinfo
(
    @EmployeeID INT,
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @DepartmentID INT
)
AS
BEGIN
IF EXISTS(SELECT EmployeeID FROM EmployeeDetails WHERE EmployeeID=@EmployeeID)
    BEGIN
     UPDATE EmployeeDetails SET FirstName=@FirstName, LASTName=@LastName, DepartmentID=@DepartmentID WHERE EmployeeID=@EmployeeID
    END
ELSE 
BEGIN
    INSERT INTO EmployeeDetails(EmployeeID, FirstName, LASTName, DepartmentID)
    VALUES(@EmployeeID, @FirstName, @LastName, @DepartmentID)
END
END
EXECUTE usp_Upsert_Employeeinfo 200, 'Divya','Ganga',20000

Q) Write a procedure which will perform INSERT operation in employeedeatils Table:
but before insert you have to check Departmentname which is passed by the user is present
in the Department table or not.
if it is not present then we have to display a message 'Departname does not exits' if present then
insert data into employeedeatils  a) EmployeeID, b) FirstName c) LastName d) Departmentname

CREATE PROCEDURE usp_Updsert_Employeeinfo
(
    @EmployeeID INT,
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50),
    @DepartmentName VARCHAR(100)
)
AS
BEGIN
IF EXISTS (SELECT DepartmentName FROM Department WHERE DepartmentName=@DepartmentName)
    BEGIN

    DECLARE @DepartmentID INT
    SELECT @DepartmentID=DepartmentID FROM Department WHERE DepartmentName = @DepartmentName;
    
    INSERT INTO EmployeeDetails(EmployeeID, FirstName, LASTName, DepartmentID)
    VALUES(@EmployeeID, @FirstName, @LastName, @DepartmentID)
    
    END
ELSE 
    BEGIN
    PRINT 'Departname does not exits';
    END
END;
------- *******************
EXception handling ---
It is a mechanism to handle the runtime error

a) SYNTAX ERROR --> SELECT FROM EmployeeDetails
b) Runtime error --> SELECT 1 + 'A' 

BEGIN TRY 
    SELECT 1 + 1 
    SELECT 1 + 'A'
    SELECT * FROM EmployeeDetails
END TRY 
BEGIN CATCH
SELECT 'Something went Wrong'
END CATCH

--- Example 
ALTER PROCEDURE usp_delete_employeeData
(
    @EmployeeID INT
) 
AS 
BEGIN

BEGIN TRY 
    SELECT 1 + 'A'
    DELETE FROM EmployeeDetails WHERE EmployeeID=@EmployeeID
END TRY 
BEGIN CATCH
    SELECT 'Gone wrong'
    INSERT INTO ProcedureErrorLog(ProcedureName, ErrorData, ErrorMessage, ErrorLineNo)
    SELECT ERROR_PROCEDURE(), GETDATE(), ERROR_MESSAGE(), ERROR_LINE() 
END CATCH 
END;

EXECUTE usp_delete_employeeData 200


SELECT * FROM  ProcedureErrorLog

CREATE TABLE ProcedureErrorLog
(
    ProcedureName VARCHAR(500),
    ErrorData DATETIME,
    ErrorMessage VARCHAR(MAX),
    ErrorLineNo INT
)


-------
SELECT DB_NAME()

SELECT @@SERVERNAME

-- SHOW DATABASE
-- STANDARD SELECT QUERIES
-- WE CREATED A TABLE STUDENTS (NAME)
SELECT * , --name..., --col1, col2 -- what to get/retreive
FROM STUDENTS --TABLE-NAME -- FROM WHERE TO GET
WHERE condition --age > 16 --filter rows (single rows)
GROUP BY col1-- grouping rows (AGGREGATE FUNCTION) --min max sum AVERAGE 
HAVING filter_condition --FILER GROUPS
ORDER BY NAME -- DEFAULT COMES BY DESC .. ASC ---SORT THE RESULTS



