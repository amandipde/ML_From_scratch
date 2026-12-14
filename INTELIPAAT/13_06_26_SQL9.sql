USE MY_DB_ONLINE

GO -- EXECUTE THE BRANCH

DDL Trigger: -- This trigger will be fired when any DDL command is executed

--
SYNTAX:
CREATE TRIGGER trigger_name ON DATABASE 
AFTER DDL_OPERATION(create_table, alter_table, drop_table)
AS 
BEGIN

END

Q)Write a trigger whenever we are creating a table we have to display a message 'a table has been created'.

CREATE TRIGGER tr_display_create_table_msg ON DATABASE 
AFTER CREATE_TABLE
AS 
BEGIN

SELECT 'a table has been created' 

END

CREATE TABLE TestData(ID INT)

Q) Write a trigger which will fired when someone is dropping a table 'a table has been droppped'
--
CREATE TRIGGER tr_display_drop_table_msg ON DATABASE 
AFTER DROP_TABLE
AS 
BEGIN

SELECT 'a table has been dropped' 

END

DROP TABLE TestData

-- Similarly for ALTER. ---> ALTER_TABLE

CREATE TABLE SalesData
(
    SalesPerson VARCHAR(100),
    Quarter VARCHAR(10),
    Amount INT
);

INSERT INTO SalesData (SalesPerson, Quarter, Amount)
VALUES
('Aman', 'Q1', 5000),
('Aman', 'Q2', 7000),
('Aman', 'Q1', 3000), -- Another Q1 entry for Aman to show how SUM works
('Aman', 'Q3', 4500),
('Aman', 'Q4', 6000),
('Simon', 'Q1', 4000),
('Simon', 'Q2', 6000),
('Simon', 'Q4', 9000);

-- View the raw data before pivoting
SELECT * FROM SalesData;

PIVOT --> this command is used to transform the data into column format.BIGINT

SELECT SalesPerson, [Q1], [Q2], [Q3], [Q4] 
FROM 
    -- Your 1st step: The clean source data subquery
    (SELECT SalesPerson, Quarter, Amount FROM SalesData) AS A
PIVOT
    -- Your 2nd step: The aggregation and column transformation
    (
        SUM(Amount) 
        FOR Quarter IN ([Q1], [Q2], [Q3], [Q4])
    ) AS P;

-- Alias 
SELECT FirstName AS [First Name ] FROM EmployeeDetails

UNPIVOT --> transform the data from column to row
CREATE TABLE StudentMarks
(
    StudentID INT PRIMARY KEY,
    English INT,
    Math INT,
    Science INT
);

INSERT INTO StudentMarks (StudentID, English, Math, Science)
VALUES
(101, 85, 92, 78),
(102, 90, 88, 95);

-- View the raw wide data before unpivoting
SELECT * FROM StudentMarks;


SELECT StudentID, SubjectName, Marks
FROM
    -- Your 1st step: Selecting the source table alias
    (SELECT StudentID, English, Math, Science FROM StudentMarks) AS P1
UNPIVOT
    -- Your 2nd step: The transformation logic
    (
        Marks FOR SubjectName IN ([English], [Math], [Science]) -- --SubjectName becomes your new descriptor column (populated by the literal string names of the column headers themselves).
    ) AS UnPvt;
---********---Some Important Functions-----

SELECT GETDATE()

CONVERT()
CAST()
ISNULL()
COALESCE()
IIF()
STUFF()


Want to convert the DATA ?
SELECT CONVERT (VARCHAR(20), GETDATE(), 103) --> 103 is the format code find online
SELECT CONVERT (VARCHAR(20), GETDATE(), 104)
SELECT CONVERT (VARCHAR(20), CAST('2026-10-06' AS DATE), 104)


CAST FUNCTION:
Can we convert say INT to STRING?
SELECT CAST (1 AS VARCHAR) + 'A' 
SELECT CAST (GETDATE() AS DATE)
SELECT CAST (GETDATE() AS DATE)

ISNULL() --> This function will accept two param:
 a)-CoulmnName/Data 
 b)-data/columnname 
if first parameter value is null then it will automatically consider the second value as output

SELECT ISNULL(Salary,0) FROM employees

COALESCE(): evaluates a list of arguments in order from left to right and returns the very first non-null value it encounters.

CREATE TABLE UserContacts
(
    UserID INT PRIMARY KEY,
    UserName VARCHAR(100),
    WorkEmail VARCHAR(100),
    PersonalEmail VARCHAR(100),
    BackupEmail VARCHAR(100)
);

INSERT INTO UserContacts VALUES
(1, 'Aman', NULL, 'aman.personal@email.com', 'backup@email.com'), -- Has personal & backup
(2, 'Simon', 'simon.work@company.com', NULL, NULL),            -- Has work only
(3, 'Jessie', NULL, NULL, 'jessie.backup@email.com'),          -- Has backup only
(4, 'Danny', NULL, NULL, NULL);
SELECT * FROM UserContacts
SELECT UserName,COALESCE(WorkEmail, PersonalEmail, BackupEmail, 'No Email Provided') AS PrimaryContactEmail FROM UserContacts;

IIF:
if user getting salary more than 80 k then good salary else avg salary?

SELECT Salary, 
IIF(Salary > 8000, 'Good Salary', 'Avg Salary') AS Salary_Status FROM Employees


STUFF()::
  1)column_name/string
  2)starting index NO
  3)How many characters you want to replace 
  4)new string value
SELECT REPLACE('Sahil','sa','b')
Write a query to replace first three letter with 'A' string data
SELECT STUFF('Amandip', 1,3,'A')

---*******----------
ROLLUP::
CREATE TABLE Sales
(
    SalesID INT IDENTITY(1,1) PRIMARY KEY,
    Continent VARCHAR(100),
    Country VARCHAR(100),
    City VARCHAR(100),
    SaleAmount DECIMAL(10, 2)
);

INSERT INTO Sales (Continent, Country, City, SaleAmount)
VALUES
('Asia', 'India', 'Bangalore', 5000.00),
('Asia', 'India', 'Bangalore', 3500.00), -- Second sale in Bangalore
('Asia', 'India', 'Hyderabad', 4200.00),
('Asia', 'Japan', 'Tokyo', 6000.00),
('Europe', 'UK', 'London', 7500.00),
('Europe', 'UK', 'Manchester', 2000.00);

-- View raw data
SELECT * FROM Sales;

SELECT Continent, Country, City, SUM(SaleAmount)
FROM 
    Sales 
GROUP BY ROLLUP(Continent, Country, City) -- Aggregrate ADD

--**--
CUBE:: All possible combinations 

SELECT * FROM Sales;

SELECT Continent, Country, City, SUM(SaleAmount)
FROM 
    Sales 
GROUP BY CUBE(Continent, Country, City) 


----********
INDEX::
CREATE TABLE INDEX_Test(
    EmployeeID INT,
    EmployeeName  VARCHAR(100)
)

DECLARE @I INT=0
WHILE(@I < = 100000)


SELECT  * FROM Index_Test WHERE EmployeeID = 5 
INDEX--> ADD
 a) Clustered index: we can create maximum one clustered index per TABLE
 and this index will automatically be created when we create a PRIMARY KEY
 b) NonCluster 