CREATE DATABASE Data_transformer;

USE Data_transformer;

CREATE TABLE Customers(
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR (20) NOT NULL,
    LastName VARCHAR (20) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    RegistrationDate DATE NOT NULL
);

-- Inserting records into the Customers table

INSERT INTO Customers
(FirstName, LastName, Email, RegistrationDate)
VALUES
('John', 'Doe', 'john.doe@email.com', '2022-03-15'),
('Jane', 'Smith', 'jane.smith@email.com', '2021-11-02'),
('Rahul', 'Sharma', 'rahul.sharma@email.com', '2023-01-10'),
('Priya', 'Patel', 'priya.patel@email.com', '2024-05-20'),
('Amit', 'Verma', 'amit.verma@email.com', '2022-08-12'),
('Neha', 'Shah', 'neha.shah@email.com', '2023-06-25');

SELECT * FROM Customers;

--------------------------------------------------------------------------------------------

CREATE TABLE Orders(
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0),
    FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
);

-- Inserting records into the Orders table

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 3, '2023-09-15', 2500.00),
(104, 4, '2024-01-05', 750.00),
(105, 5, '2024-03-12', 1200.00),
(106, 6, '2024-06-20', 950.50);

SELECT * FROM Orders;

--------------------------------------------------------------------------------------------

CREATE TABLE Employees(
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    LastName VARCHAR(20) NOT NULL,
    Department VARCHAR(20),
    HireDate DATE NOT NULL,
    Salary DECIMAL(10,2)
);


-- Inserting records into the Employees table

INSERT INTO Employees
(FirstName, LastName, Department, HireDate, Salary)
VALUES
('Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
('Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
('Amit', 'Shah', 'IT', '2019-06-10', 75000.00),
('Neha', 'Patel', 'Finance', '2022-08-25', 40000.00),
('Rahul', 'Mehta', 'Marketing', '2021-05-12', 60000.00),
('Priya', 'Desai', 'Operations', '2023-02-18', 45000.00);

SELECT * FROM Employees;

--------------------------------------------------------------------------------------------

-- INNER JOIN - Retrieve all orders and customer details where orders exist
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    c.RegistrationDate,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- LEFT JOIN – Retrieve all customers and their corresponding orders (if any)
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID;


-- RIGHT JOIN Retrieve all orders and their corresponding customers
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

-- FULL OUTER JOIN Retrieve all customers and all orders, regardless of matching

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID

UNION

SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o
ON c.CustomerID = o.CustomerID;

--------------------------------------------------------------------------------------------

-- SUBQUERY
SELECT 
    c.CustomerID,
    c.FirstName,
    c.LastName,
    o.TotalAmount
FROM Customers c
INNER JOIN Orders o
ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (
    SELECT AVG(TotalAmount)
    FROM Orders
);

----------------------------------
 
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary
FROM Employees WHERE Salary > (SELECT AVG(Salary)
    FROM Employees
);

--------------------------------------------------------------------------------------------

-- Date and time functions

--Extract year and month from OrderDate
SELECT OrderID, OrderDate, YEAR(OrderDate) AS OrderYear, MONTH(OrderDate) AS OrderMonth
FROM Orders;

--Calculate difference in days between order date and current date
SELECT OrderID, OrderDate, CURDATE() AS CurrentDate, DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;

--Format OrderDate into DD-MM-YYYY
SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%m-%Y') AS FormattedDate
FROM Orders;

--------------------------------------------------------------------------------------------

--String functions

-- Concatenate FirstName and LastName to form a full name

SELECT
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;

-- Replace part of a string (John with Jonathan)

SELECT
    REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName
FROM Customers;

--Convert FirstName to uppercase and LastName to lowercase

SELECT
    UPPER(FirstName) AS UpperName,
    LOWER(LastName) AS LowerName
FROM Customers;

-- Trim extra spaces from Email field

SELECT
    TRIM(Email) AS CleanEmail
FROM Customers;

--------------------------------------------------------------------------------------------

--14
SELECT
    OrderID,
    OrderDate,
    TotalAmount,
    SUM(TotalAmount) OVER(
    ORDER BY OrderDate
    ROWS BETWEEN UNBOUNDED PRECEDING
    AND CURRENT ROW) AS RunningTotal
FROM Orders;

-- 15 Ranking function()
SELECT
    OrderID,
    TotalAmount,
    RANK() OVER(
    ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;

-- 16 CASE statement
SELECT OrderID,  TotalAmount,
    CASE
        WHEN TotalAmount > 1000 THEN '10% Discount'
        WHEN TotalAmount > 500 THEN '5% Discount'
        ELSE 'No Discount'
    END AS Discount
FROM Orders;

-- 17 Catogories employee by salary
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Salary,
    CASE
       WHEN Salary >= 60000 THEN 'High'
       WHEN Salary >= 45000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;
