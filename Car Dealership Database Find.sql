/*1. get all dealerships */
USE CarDealership;

SELECT *
FROM dealerships;

/* 2. Find all vehicles for a specific dealership */
USE CarDealership;

SELECT *
FROM inventory 
JOIN dealerships d ON i.dealership_id = d.dealership_id
JOIN vehicles v ON i.VIN = v.VIN
WHERE d.dealership_id = 1;

/*3. Find a car by VIN */
USE CarDealership;
SELECT *
FROM vehicles
WHERE VIN = 'VIN001';

/*4. Find the dealership where a certain car is located, by VIN  */
USE CarDealership;

SELECT *
FROM inventory 
JOIN dealerships ON i.dealership_id = d.dealership_id
WHERE VIN = 'VIN001';

/* 5. Find all Dealerships that have a certain car type */
USE CarDealership;
SELECT *
FROM inventory i
JOIN dealerships  ON dealership_id = dealership_id
JOIN vehicles  ON i.VIN = v.VIN
WHERE v.make = 'Ford'
  AND v.model = 'Explorer';
  
/* 6. Get all sales information for
 a specific dealer for a specific date range*/
USE CarDealership;
SELECT *
FROM sales_contracts 
JOIN vehicles  ON sc.VIN = v.VIN
JOIN inventory ON v.VIN = i.VIN
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE d.dealership_id = 1
  AND sc.sale_date BETWEEN '2024-01-01' AND '2024-12-31'
ORDER BY sc.sale_date;