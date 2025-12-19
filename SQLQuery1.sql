CREATE DATABASE Market;
USE Market;
CREATE TABLE Products (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
);
ALTER TABLE Products
ADD Brand NVARCHAR(50);
INSERT INTO Products (Name, Price, Brand) VALUES 
('Laptop',        1200.00, 'AsusTUF'),
('Phone',          899.99, 'Iphone'),
('Headphones',     129.50, 'AirPods'),
('Mouse',           25.00, 'Logitech'),
('Printer',        180.00, 'Canon'),
('Smart Watch',    210.00, 'AppleWatch'),
('Tablet',         340.00, 'IPad');
UPDATE Products
SET Price = 620.00
WHERE Name = 'Tablet';

UPDATE Products
SET Brand = 'Macbook'
WHERE Brand = 'AsusTUF';

DELETE FROM Products
WHERE Name = 'Mouse';

DELETE FROM Products
WHERE Name = 'Printer';

SELECT *
FROM Products
WHERE Price < (SELECT AVG(Price) FROM Products)

SELECT *
FROM Products
WHERE Price > 10;

SELECT
    Name + ' - ' + Brand AS ProductInfo
FROM Products
WHERE LEN(Brand) > 5;

CREATE TABLE Employee 
(
Id INT IDENTITY(1,1) PRIMARY KEY,
FullName NVARCHAR(255) NOT NULL,
Age INT CHECK(AGE>0) NOT NULL,
Email NVARCHAR(255) NOT NULL UNIQUE, 
Salary DECIMAL(10,2) CHECK(Salary BETWEEN 300 AND 2000) NOT NULL);


INSERT INTO Employee(FullName,Age,Email,Salary)
VALUES ('Sayavush Gurbanov',18, 'sayavushgurbanov@gmail.com', 1800),
('Mammad Mammadov',26, 'mammadov@gmail.com', 1600)

SELECT * FROM Employee;
UPDATE Employee
SET Salary = 1300
WHERE Id = 1;
DELETE FROM Employee
WHERE Id = 1;
INSERT INTO Employee (FullName,Age,Email,Salary)
VALUES ('Huseyn Qasanov', 22, 'huseyn@gmail.com', 1550)











