use northwind;

/*1. How many suppliers are there? Use a query! */
SELECT COUNT(*) AS total_suppliers
FROM Suppliers;

/*2. What is the sum of all the employee's salaries?*/
SELECT SUM(Salary) AS total_salary
FROM Employees;

/*3. What is the price of the cheapest item that Northwind sells?*/
SELECT MIN(UnitPrice) AS cheapest_price
FROM Products;

/*4. What is the average price of items that Northwind sells?*/
SELECT AVG(UnitPrice) AS average_price
FROM Products;

/*5. What is the price of the most expensive item that Northwind sells?*/
SELECT MAX(UnitPrice) AS most_expensive
FROM Products;

/*6. Supplier ID and number of items they supply (only Products table)*/
SELECT SupplierID, COUNT(*) AS number_of_items
FROM Products
GROUP BY SupplierID;

/*7. Category ID and average price of items in the category*/
SELECT SupplierID, COUNT(*) AS number_of_items
FROM Products
GROUP BY SupplierID;

/*8. Suppliers that provide at least 5 items*/
SELECT SupplierID, COUNT(*) AS number_of_items
FROM Products
GROUP BY SupplierID
HAVING COUNT(*) >= 5;

/*9. Product ID, name, and inventory value (UnitPrice × UnitsInStock) */
SELECT ProductID,ProductName,
    UnitPrice * UnitsInStock AS InventoryValue
FROM Products
ORDER BY 
    InventoryValue DESC, ProductName ASC;



