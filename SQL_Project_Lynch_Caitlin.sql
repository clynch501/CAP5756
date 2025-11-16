-- SQL project -  TFDS Course \
--*************************************\
-- Important: CAP4755 section students should only answer questions 1 to 5 \

-- Use your database\
-- Code here:\
USE cal98

--1. Create a table in your database named Pilot\
-- Add variables: PilotID (primary key), Name, State\
-- Populate the table with fake data - at least 5 rows\
-- Select everything from the table\
CREATE TABLE Pilot
(
PilotID int Primary Key identity(1,1),
Name varchar(50),
State varchar(50),
)
INSERT INTO Pilot(Name, State)
VALUES ('John Doe','FL');
INSERT INTO Pilot(Name, State)
VALUES ('Jill Doe','GA');
INSERT INTO Pilot(Name, State)
VALUES ('Jane Doe','CA');
INSERT INTO Pilot(Name, State)
VALUES ('Jack Smith','NY');
INSERT INTO Pilot(Name, State)
VALUES ('Jennifer Washington','FL');
SELECT*
FROM Pilot

--2. Create a table in your database named Certification\
-- Add variables: CertificateID (Primary), PilotID (foreign key references to Pilot table), Certifcation_Level\
-- Populate the table with fake data - at least 5 rows. (Consider Certification_Level = 1 for Student Pilot and 2 for Professional Pilot)\
-- Select everything from the table\
CREATE TABLE Certification
(
CertificateID int Primary Key identity(1,1),
PilotID int FOREIGN KEY REFERENCES Pilot(PilotID),
Certification_Level int,
)
INSERT INTO Certification(PilotID, Certification_Level)
VALUES('1','1')
INSERT INTO Certification(PilotID, Certification_Level)
VALUES('2','1')
INSERT INTO Certification(PilotID, Certification_Level)
VALUES('3','2')
INSERT INTO Certification(PilotID, Certification_Level)
VALUES('4','2')
INSERT INTO Certification(PilotID, Certification_Level)
VALUES('5','1')
SELECT*
FROM Certification

--Use AdventureWorks database \
USE AdventureWorks

--3. Write a query to list the SalesOrderID, SalesOrderDetailID, ProductID, OrderQty from SalesOrderDetail table\
SELECT SalesOrderID, SalesOrderDetailID, ProductID, OrderQty
FROM Sales.SalesOrderDetail

--4. Write a query to list the SalesOrderID, TerritoryID from SalesOrderHeader table\
SELECT SalesOrderID, TerritoryID
FROM Sales.SalesOrderHeader

--5. Write a query to list the name of the Product, ProductID, OrderQty \
-- and SalesOrderId by joining Product and SalesOrderDetail Tables\
SELECT p.Name, p.ProductID, s.OrderQty, SalesOrderID
FROM Production.Product p
JOIN Sales.SalesOrderDetail s on p.ProductID = s.ProductID

--6. Write a query to list the name of the Product, ProductID, Total OrderQty by ProductID\
-- by joining Product and SalesOrderDetail Tables\
SELECT p.Name, p.ProductID, Total_OrderQty
FROM Production.Product p
INNER JOIN (SELECT s.ProductID,
SUM(OrderQty) as Total_OrderQty
FROM Sales.SalesOrderDetail s
GROUP BY s.ProductID) as subq 
on Total_OrderQty = subq.Total_OrderQty

--7. Pick a SalesOrderID from SalesOrderDetail table and find the total OrderQty and Average UnitPrice\
SELECT SalesOrderID
FROM Sales.SalesOrderDetail

SELECT SUM(OrderQty) as Total_OrderQty
FROM Sales.SalesOrderDetail
WHERE SalesOrderID = 43665;

SELECT AVG(UnitPrice) as AvgUnitPrice
FROM Sales.SalesOrderDetail
WHERE SalesOrderID = 43665;



