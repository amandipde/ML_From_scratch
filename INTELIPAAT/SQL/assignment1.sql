----------
--Assignment1
-----------
CREATE DATABASE asig_1DB_ONLINE
USE asig_1DB_ONLINE
GO
------------------------
CREATE TABLE Salesman (
SalesmanId INT,
Name VARCHAR(255),
Commission DECIMAL(10, 2),
City VARCHAR(255),
Age INT
);
INSERT INTO Salesman (SalesmanId, Name, Commission, City, Age)
VALUES
(101, 'Joe', 50, 'California', 17),
(102, 'Simon', 75, 'Texas', 25),
(103, 'Jessie', 105, 'Florida', 35),
(104, 'Danny', 100, 'Texas', 22),
(105, 'Lia', 65, 'New Jersey', 30);

CREATE TABLE Customer (
SalesmanId INT,
CustomerId INT,
CustomerName VARCHAR(255),
PurchaseAmount INT,
);

INSERT INTO Customer (SalesmanId, CustomerId, CustomerName, PurchaseAmount)
VALUES
(101, 2345, 'Andrew', 550),
(103, 1575, 'Lucky', 4500),
(104, 2345, 'Andrew', 4000),
(107, 3747, 'Remona', 2700),
(110, 4004, 'Julia', 4545);

CREATE TABLE Orders (OrderId int, CustomerId int, SalesmanId int, Orderdate Date, Amount
money)

INSERT INTO Orders Values
(5001,2345,101,'2021-07-01',550),
(5003,1234,105,'2022-02-15',1500)
---*********************************************************************************
SELECT * FROM Salesman
SELECT * FROM Customer
SELECT * FROM Orders
--1)
--****INSERT INTO Orders-------
INSERT INTO Orders VALUES(5005, 4321, 200, '2026-06-12', 1000)


--2)
--*********--- PRIMARY KEY constraint for SalesmanId column in Salesman table------
ALTER TABLE Salesman ALTER COLUMN SalesmanId INT NOT NULL;
ALTER TABLE Salesman ADD CONSTRAINT PRIMARY_KEY_Salesman PRIMARY KEY (SalesmanId);

INSERT INTO Salesman (SalesmanId) VALUES(101) --> should raise an exception

--*****--Add default constraint for City column in Salesman table--
ALTER TABLE Salesman ADD CONSTRAINT Default_Constraint DEFAULT 'INDIA' FOR City

INSERT INTO Salesman (SalesmanId, Name) VALUES(10000,'Sahil') 

DELETE FROM Salesman WHERE SalesmanId = 10000 AND Name = 'Sahil';
--***---Foreign Key constraint for SalesmanId column in Customer table---
/*  */


--3) 