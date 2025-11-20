use northwind;

/* 1 */
SELECT 
    products.ProductID,
    products.ProductName,
    products.UnitPrice,
    categories.CategoryName
FROM Products 
JOIN Categories  ON products.CategoryID = categories.CategoryID
ORDER BY 
    categories.CategoryName,
    products.ProductName; 
    
    /*2*/
    SELECT 
    products.ProductID,
    products.ProductName,
    products.UnitPrice,
    suppliers.CompanyName AS SupplierName
FROM Products 
JOIN Suppliers  ON p.SupplierID = s.SupplierID
WHERE products.UnitPrice > 75
ORDER BY products.ProductName;

/*3*/
SELECT 
    products.ProductID,
    products.ProductName,
    products.UnitPrice,
    categories.CategoryName,
    suppliers.CompanyName AS SupplierName
FROM Products 
JOIN Categories ON products.CategoryID = categories.CategoryID
JOIN Suppliers ON products.SupplierID = suppliers.SupplierID
ORDER BY products.ProductName;

/*4*/
SELECT products.ProductName,categories.CategoryName
FROM products
JOIN categories  ON CategoryID = categories.CategoryID
WHERE products.UnitPrice = (
    SELECT MAX(UnitPrice)
    FROM Products
);

/*5*/
SELECT 
    orders.OrderID,
    orders.ShipName,
    orders.ShipAddress,
    shippers.CompanyName AS ShipperName
FROM Orders 
JOIN Shippers  ON orders.ShipVia = shippers.ShipperID
WHERE orders.ShipCountry = 'Germany';





