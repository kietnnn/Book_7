DROP DATABASE IF EXISTS CarDealership;
CREATE DATABASE CarDealership;
USE CarDealership;

CREATE TABLE dealerships(
 dealership_id INT AUTO_INCREMENT primary key,
 name varchar(50),
 address VARCHAR(50),
 phone VARCHAR(12)
 );
 
 CREATE TABLE vehicles(
 VIN VARCHAR(17) PRIMARY KEY,
 make VARCHAR(50),
 model VARCHAR(50),
 year INT,
 price DECIMAL(10,2),
 SOLD BOOLEAN DEFAULT FALSE
);

CREATE TABLE inventory (
dealership_id INT,
VIN VARCHAR(17),
PRIMARY KEY (dealership_id, VIN),

FOREIGN KEY (dealership_id) REFERENCES dealerships(dealership_id),
FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

CREATE TABLE sales_contracts (
id INT AUTO_INCREMENT PRIMARY KEY,
VIN VARCHAR(17),
customer_name VARCHAR(50),
sale_date DATE,
sale_price DECIMAL(10,2),

    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);
