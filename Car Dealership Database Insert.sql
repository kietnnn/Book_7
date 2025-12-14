INSERT INTO dealerships (name, addressaddress, phone) VALUES 
('City Auto Center', '789 City Ave', '555-555-1001'),
('Premium Cars Hub', '321 Luxury Blvd', '555-555-1002'),
('Budget Auto Sales', '654 Economy Rd', '555-555-1003');

INSERT INTO vehicles (VIN, make, model, year, price, SOLD) VALUES 
('VIN2001', 'Ford', 'Explorer', 2021, 'Blue', 33999.00, FALSE),
('VIN2002', 'Toyota', 'RAV4', 2020, 'White', 27999.00, TRUE),
('VIN2003', 'Honda', 'CR-V', 2022, 'Black', 30999.00, FALSE),
('VIN2004', 'Chevrolet', 'Tahoe', 2019, 'Gray', 41999.00, TRUE),
('VIN2005', 'BMW', 'X5', 2021, 'Black', 55999.00, FALSE),
('VIN2006', 'Audi', 'Q7', 2020, 'Silver', 52999.00, FALSE),
('VIN2007', 'Hyundai', 'Tucson', 2023, 'Red', 28999.00, FALSE),
('VIN2008', 'Kia', 'Sportage', 2022, 'Blue', 26999.00, FALSE),
('VIN2009', 'Mazda', 'CX-5', 2021, 'White', 29999.00, TRUE),
('VIN2010', 'Subaru', 'Outback', 2022, 'Green', 31999.00, FALSE);

INSERT INTO inventory (dealership_id, VIN) VALUES
(1, 'VIN2001'),
(1, 'VIN2002'),
(2, 'VIN2003'),
(2, 'VIN2004'),
(3, 'VIN2005'),
(3, 'VIN2006'),
(1, 'VIN2007'),
(2, 'VIN2008'),
(3, 'VIN2009'),
(1, 'VIN2010');

INSERT INTO sales_contracts (VIN, customer_name, sale_date, sale_price) VALUES
('VIN2002', '2024-01-05', 27000.00, 'Daniel Carter'),
('VIN2004', '2024-02-12', 40500.00, 'Emily Watson'),
('VIN2009', '2024-03-20', 29500.00, 'Robert Lee');




 
