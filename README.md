<div align="center">

# 🔄 Data Transformer

### Turning raw relational data into meaningful insights with MySQL

**MySQL 8.0+ &nbsp;•&nbsp; 3 Tables &nbsp;•&nbsp; 17 SQL Tasks**

</div>

---

## 📑 Table of Contents

- [Project Overview](#-project-overview)
- [Features](#-features)
- [Technologies Used](#-technologies-used)
- [Database Design](#-database-design)
- [The 17 SQL Tasks](#-the-17-sql-tasks)
- [Project Structure](#-project-structure)
- [Installation and Execution](#-installation-and-execution)
- [Learning Outcomes](#-learning-outcomes)
- [Future Improvements](#-future-improvements)
- [Author](#-author)

---

## 📌 Project Overview

**Data Transformer** is a MySQL project that demonstrates how relational data can be created, combined, transformed and analyzed. It uses a small dataset of customers, orders and employees to solve **17 practical SQL tasks**, ranging from table joins to window functions.

The project covers the full workflow: database creation, table design with constraints, data insertion and analytical querying.

---

## ✨ Features

- Relational schema with primary key, foreign key, `UNIQUE`, `NOT NULL` and `CHECK` constraints
- `INNER`, `LEFT`, `RIGHT` and `FULL OUTER JOIN` operations
- Subqueries for above-average comparisons
- Date and time functions for extraction, difference and formatting
- String functions for cleaning and reshaping text
- Window functions for running totals and ranking
- `CASE` statements for business rules such as discounts and salary bands

---

## 🧰 Technologies Used

| Technology | Purpose |
|---|---|
| **MySQL 8.0+** | Database management system (required for window functions) |
| **SQL** | Data definition, manipulation and analysis |
| **MySQL Workbench** | Writing and executing queries |
| **Visual Studio Code** |	Writing and editing the SQL script |
| **Git and GitHub** | Version control and project hosting |

---

## 🧩 Database Design

Database name: `Data_transformer`

### Customers

| Column | Data Type | Constraints |
|---|---|---|
| `CustomerID` | `INT` | Primary Key, Auto Increment |
| `FirstName` | `VARCHAR(20)` | Not Null |
| `LastName` | `VARCHAR(20)` | Not Null |
| `Email` | `VARCHAR(100)` | Unique, Not Null |
| `RegistrationDate` | `DATE` | Not Null |

### Orders

| Column | Data Type | Constraints |
|---|---|---|
| `OrderID` | `INT` | Primary Key, Auto Increment |
| `CustomerID` | `INT` | Foreign Key → `Customers.CustomerID` |
| `OrderDate` | `DATE` | Not Null |
| `TotalAmount` | `DECIMAL(10,2)` | Not Null, Check `>= 0` |

### Employees

| Column | Data Type | Constraints |
|---|---|---|
| `EmployeeID` | `INT` | Primary Key, Auto Increment |
| `FirstName` | `VARCHAR(20)` | Not Null |
| `LastName` | `VARCHAR(20)` | Not Null |
| `Department` | `VARCHAR(20)` | Optional |
| `HireDate` | `DATE` | Not Null |
| `Salary` | `DECIMAL(10,2)` | Optional |

### Relationships

```mermaid
flowchart TB
    C(("👥<br/>CUSTOMERS"))
    O(("🛒<br/>ORDERS"))
    E(("💼<br/>EMPLOYEES"))

    C == "1 places many" ==> O
    C -.- CC("🔑 CustomerID<br/>FirstName<br/>LastName<br/>Email<br/>RegistrationDate")
    O -.- OC("🔑 OrderID<br/>🔗 CustomerID<br/>OrderDate<br/>TotalAmount")
    E -.- EC("🔑 EmployeeID<br/>FirstName<br/>LastName<br/>Department<br/>HireDate<br/>Salary")

    classDef cust fill:#DBEAFE,stroke:#2563EB,stroke-width:4px,color:#1E3A8A
    classDef ord fill:#FEF3C7,stroke:#D97706,stroke-width:4px,color:#78350F
    classDef emp fill:#DCFCE7,stroke:#16A34A,stroke-width:4px,color:#14532D
    class C,CC cust
    class O,OC ord
    class E,EC emp
```

- **Customers → Orders** is a **one-to-many** relationship: one customer can place many orders.
- **Employees** is an independent table, used for salary analysis.

---

## 🧠 The 17 SQL Tasks

| # | Task | Concept |
|:-:|---|---|
| 1 | Orders with their customer details | `INNER JOIN` |
| 2 | All customers and their orders, if any | `LEFT JOIN` |
| 3 | All orders and their customers | `RIGHT JOIN` |
| 4 | All customers and all orders | `FULL OUTER JOIN` |
| 5 | Orders above the average amount | Subquery |
| 6 | Employees earning above the average salary | Subquery |
| 7 | Year and month of each order | `YEAR()`, `MONTH()` |
| 8 | Days since each order | `DATEDIFF()`, `CURDATE()` |
| 9 | Order date as DD-MM-YYYY | `DATE_FORMAT()` |
| 10 | Customer full name | `CONCAT()` |
| 11 | Replace "John" with "Jonathan" | `REPLACE()` |
| 12 | Change the case of names | `UPPER()`, `LOWER()` |
| 13 | Remove extra spaces from emails | `TRIM()` |
| 14 | Cumulative order value | `SUM() OVER()` |
| 15 | Rank orders by amount | `RANK() OVER()` |
| 16 | Assign order discounts | `CASE` |
| 17 | Categorize employees by salary | `CASE` |

### 🔗 Joins

<details>
<summary><b>1. INNER JOIN</b></summary>

```sql
SELECT c.CustomerID, c.FirstName, c.LastName, c.Email, c.RegistrationDate,
       o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;
```
</details>

<details>
<summary><b>2. LEFT JOIN</b></summary>

```sql
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID;
```
</details>

<details>
<summary><b>3. RIGHT JOIN</b></summary>

```sql
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
```
</details>

<details>
<summary><b>4. FULL OUTER JOIN</b></summary>

MySQL has no native `FULL OUTER JOIN`, so it is emulated by combining a `LEFT JOIN` and a `RIGHT JOIN` with `UNION`.

```sql
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION
SELECT c.CustomerID, c.FirstName, c.LastName, o.OrderID, o.OrderDate, o.TotalAmount
FROM Customers c
RIGHT JOIN Orders o ON c.CustomerID = o.CustomerID;
```
</details>

### 🔍 Subqueries

<details>
<summary><b>5. Orders above the average amount</b></summary>

```sql
SELECT c.CustomerID, c.FirstName, c.LastName, o.TotalAmount
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);
```

**Result:** Rahul Sharma (2500.00) and Amit Verma (1200.00).
</details>

<details>
<summary><b>6. Employees above the average salary</b></summary>

```sql
SELECT EmployeeID, FirstName, LastName, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);
```

**Result:** Susan Lee, Amit Shah and Rahul Mehta.
</details>

### 📅 Date and Time Functions

<details>
<summary><b>7. Extract year and month</b></summary>

```sql
SELECT OrderID, OrderDate,
       YEAR(OrderDate) AS OrderYear,
       MONTH(OrderDate) AS OrderMonth
FROM Orders;
```
</details>

<details>
<summary><b>8. Days since the order date</b></summary>

```sql
SELECT OrderID, OrderDate, CURDATE() AS CurrentDate,
       DATEDIFF(CURDATE(), OrderDate) AS DaysDifference
FROM Orders;
```
</details>

<details>
<summary><b>9. Format the order date</b></summary>

```sql
SELECT OrderID, DATE_FORMAT(OrderDate, '%d-%m-%Y') AS FormattedDate
FROM Orders;
```
</details>

### 🔤 String Functions

<details>
<summary><b>10. Concatenate names</b></summary>

```sql
SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Customers;
```
</details>

<details>
<summary><b>11. Replace part of a string</b></summary>

```sql
SELECT REPLACE(FirstName, 'John', 'Jonathan') AS UpdatedName
FROM Customers;
```
</details>

<details>
<summary><b>12. Uppercase and lowercase</b></summary>

```sql
SELECT UPPER(FirstName) AS UpperName, LOWER(LastName) AS LowerName
FROM Customers;
```
</details>

<details>
<summary><b>13. Trim extra spaces</b></summary>

```sql
SELECT TRIM(Email) AS CleanEmail
FROM Customers;
```
</details>

### 📈 Window Functions

<details>
<summary><b>14. Running total</b></summary>

```sql
SELECT OrderID, OrderDate, TotalAmount,
       SUM(TotalAmount) OVER (
           ORDER BY OrderDate
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS RunningTotal
FROM Orders;
```

**Result:** the running total reaches 5751.75.
</details>

<details>
<summary><b>15. Rank orders by amount</b></summary>

```sql
SELECT OrderID, TotalAmount,
       RANK() OVER (ORDER BY TotalAmount DESC) AS OrderRank
FROM Orders;
```

**Result:** order 103 (2500.00) ranks first.
</details>

### 🎯 CASE Statements

<details>
<summary><b>16. Order discounts</b></summary>

```sql
SELECT OrderID, TotalAmount,
       CASE
           WHEN TotalAmount > 1000 THEN '10% Discount'
           WHEN TotalAmount > 500  THEN '5% Discount'
           ELSE 'No Discount'
       END AS Discount
FROM Orders;
```
</details>

<details>
<summary><b>17. Salary categories</b></summary>

```sql
SELECT EmployeeID, FirstName, LastName, Salary,
       CASE
           WHEN Salary >= 60000 THEN 'High'
           WHEN Salary >= 45000 THEN 'Medium'
           ELSE 'Low'
       END AS SalaryCategory
FROM Employees;
```
</details>

---

## 📁 Project Structure

```
├── Data_transformer.sql  
├── Output.txt
└── README.md                
```
---

## 🚀 Installation and Execution

### Prerequisites

- MySQL Server 8.0 or later
- MySQL Workbench or the MySQL command-line client
- Git (optional)

### 1. Clone the repository

```bash
git clone https://github.com/princy1806/Data_transformer.git
cd Data_transformer
```

### 2. Run the script

**Option A: MySQL Workbench**

1. Connect to your local MySQL server.
2. Open `data_transformer.sql` using **File → Open SQL Script**.
3. Click the **Execute** (⚡) button to run the whole script.

**Option B: Command line**

```bash
mysql -u root -p < data_transformer.sql
```

### 3. Verify the setup

```sql
USE Data_transformer;
SHOW TABLES;
```

---

## 👤 Author

<div align="center">

**Pansuriya Princy**





