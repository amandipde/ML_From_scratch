USE MY_DB_ONLINE
GO -- EXECUTE THE BRANCH 
DATE DATA TYPE  --
    a) DATE -- format 'yyyy-mm-dd' 
    b) DATETIME --format 'yyyy-mm-dd hh:min:sec.ms'
    c) TIME
CREATE TABLE OrderInfo(
    OrderID INT,
    OrderDate DATE
)
INSERT INTO OrderInfo VALUES (1,'2026-05-24')
INSERT INTO OrderInfo VALUES (1,'2026-05-24 12:54:31.31') --> Only Date will be included

SELECT * FROM OrderInfo

ALTER TABLE OrderInfo ADD OrderTime TIME
INSERT INTO OrderInfo(OrderID, OrderDate, OrderTime) VALUES (1,'2026-05-24','12:54:31.30')
INSERT INTO OrderInfo(OrderID, OrderDate, OrderTime) VALUES (1,'2026-05-24','2026-06-24 12:54:31.30') --> Only store time

ALTER TABLE OrderInfo ADD OrderDateTime DATETIME
INSERT INTO OrderInfo(OrderDateTime) VALUES ('2026-05-24 12:54:31.30')
INSERT INTO OrderInfo(OrderDateTime) VALUES ('2026-05-27') --> for this only 000 for Time 
--** To add time zone
ALTER TABLE OrderInfo ADD DateWithTimeZone DATETIMEOFFSET

SELECT SYSDATETIMEOFFSET() -- Get date but +00 UTC
SELECT SYSDATETIMEOFFSET() AT TIME ZONE 'India Standard Time'
SELECT GETDATE()

--**----- Constraints----
CONSTRAINT --> Kind of Rule which we can use to apply on table/column level

TYPE OF CONSTRAINT:
    a) NOT NULL
    b) UNIQUE
    c) DEFAULT 
    d) CHECK
    e) PRIMARY KEY
    d) FOREIGN KEY

a) NOT NULL:
CREATE TABLE  StudentInfo_nullCheck(
    StudentID INT NOT NULL, -- or 'StudentID INT UNIQUE' --for unique
    StudentName VARCHAR(100), 
)

SELECT * FROM StudentInfo_nullCheck
INSERT INTO StudentInfo_nullCheck(StudentID, StudentName) 
VALUES (NULL, 'SAHIL') -- Exception

INSERT INTO StudentInfo_nullCheck(StudentName) 
VALUES ('SAHIL') --Exception

b) UNIQUE:

ALTER TABLE StudentInfo_nullCheck ALTER COLUMN  StudentName VARCHAR(100) UNIQUE -- This does not work 
-- The correct syntax is 
ALTER TABLE StudentInfo_nullCheck ADD CONSTRAINT UQ_StudentName UNIQUE (StudentName)
-- To DROP this constraint:
ALTER TABLE StudentInfo_nullCheck DROP CONSTRAINT UQ_StudentName


---- We can create multiple constraint on the same column 
CREATE TABLE  StudentInfo_nullCheck1(
    StudentID INT NOT NULL UNIQUE, -- multiple constraints
    StudentName VARCHAR(100) UNIQUE, 
)

c) CHECK:

CREATE TABLE  VoterInfo(
    VoterID INT,
    VoterName VARCHAR(100),
    VoterAge INT CHECK (VoterAge >= 18 AND VoterAge <= 120)
)  

SELECT * FROM VoterInfo
INSERT INTO VoterInfo(VoterID, VoterName, VoterAge) VALUES(1, 'SAHIL', 19)

--or
ALTER TABLE VoterInfo ADD CONSTRAINT CK_AGE CHECK(VoterAge BETWEEN 18 AND 120) 

d) DEFAULT:

CREATE TABLE  VoterInfo1(
    VoterID INT,
    VoterName VARCHAR(100),
    VoterAge INT CHECK (VoterAge >= 18),
    Loc VARCHAR(50) DEFAULT ('India'),
) 
ALTER TABLE VoterInfo1 ADD CONSTRAINT DF_Name DEFAULT ('Sahil') FOR VoterName 

INSERT INTO VoterInfo1(VoterID, VoterAge) 
VALUES (1, 32)

SELECT * FROM VoterInfo1

e) PRIMARY KEY:
