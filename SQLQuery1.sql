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

