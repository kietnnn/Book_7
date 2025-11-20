/* ----------------------------------------------------------
1. What is the name of the table that holds the items Northwind sells?
   → The table is named: Products
----------------------------------------------------------- */


select ProductID,ProductName,UnitPrice
from products;

select ProductID,ProductName,UnitPrice
from products
order by UnitPrice ASC; 

select ProductID,ProductName,UnitPrice
from products
where UnitPrice <= 7.50;

select ProductID,ProductName,UnitPrice,UnitsInStock
from products
where UnitsInStock >= 100
order by UnitPrice DESC;

select ProductID, ProductName, UnitPrice, UnitsInStock
from Products
where UnitsInStock >= 100
order by UnitPrice DESC, ProductName ASC;

* ----------------------------------------------------------
8. What is the name of the table that holds the types (categories)?
   → The table is named: Categories
----------------------------------------------------------- */

/* ----------------------------------------------------------
9. List all columns and all rows of Categories.
   What is the CategoryID of Seafood?
----------------------------------------------------------- */
SELECT *
FROM Categories;
-- Answer: Seafood usually has CategoryID = 8

/* ----------------------------------------------------------
10. How does Products identify the category?
    → Using CategoryID (foreign key).
    List all Seafood items.
----------------------------------------------------------- */
SELECT ProductID, ProductName, CategoryID
FROM Products
WHERE CategoryID = (
    SELECT CategoryID
    FROM Categories
    WHERE CategoryName = 'Seafood'
);

/* ----------------------------------------------------------
11. First and last names of all Northwind employees
----------------------------------------------------------- */
SELECT FirstName, LastName
FROM Employees;

/* ----------------------------------------------------------
12. Employees whose titles contain the word "manager"
----------------------------------------------------------- */
SELECT *
FROM Employees
WHERE Title LIKE '%Manager%';

/* ----------------------------------------------------------
13. List DISTINCT job titles in Employees
----------------------------------------------------------- */
SELECT DISTINCT Title
FROM Employees;

/* ----------------------------------------------------------
14. Employees with salary between $2000 and $2500
   (Assuming salary is "Salary" or "MonthlyIncome"—
   some Northwind versions have "Salary")
----------------------------------------------------------- */
SELECT *
FROM Employees
WHERE Salary BETWEEN 2000 AND 2500;

/* ----------------------------------------------------------
15. List all information about all suppliers
----------------------------------------------------------- */
SELECT *
FROM Suppliers;

/* ----------------------------------------------------------
16. What supplier supplies each product?
    Using SupplierID (foreign key).
    List all items from supplier "Tokyo Traders".
----------------------------------------------------------- */
SELECT p.ProductID, p.ProductName, s.CompanyName
FROM Products p
JOIN Suppliers s ON p.SupplierID = s.SupplierID
WHERE s.CompanyName = 'Tokyo Traders';




 