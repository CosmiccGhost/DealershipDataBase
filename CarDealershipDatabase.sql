DROP DATABASE IF EXISTS car_dealership;

CREATE DATABASE car_dealership;

USE car_dealership;

CREATE TABLE dealerships(
dealership_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(50),
address VARCHAR(50),
phone VARCHAR(12)
);

CREATE TABLE vehicles(
VIN VARCHAR(17) PRIMARY KEY,
year INT,
make VARCHAR(30),
model VARCHAR(30),
body_style VARCHAR(30),
color VARCHAR(20),
odometer INT,
price DECIMAL(10,2),
SOLD BOOLEAN
);

CREATE TABLE inventory(
dealership_id INT, 
VIN VARCHAR(17) PRIMARY KEY,

FOREIGN KEY(VIN)
REFERENCES vehicles(VIN),

FOREIGN KEY(dealership_id)
REFERENCES dealerships(dealership_id)
);

CREATE TABLE sales_contracts(
id INT AUTO_INCREMENT PRIMARY KEY,
VIN VARCHAR(17),
dealership_id INT,
customer_name VARCHAR(50),
sale_date DATE,
sale_price DECIMAL(10,2),

FOREIGN KEY(VIN)
REFERENCES vehicles(VIN),

FOREIGN KEY(dealership_id)
REFERENCES dealerships(dealership_id)
);

CREATE TABLE lease_contracts(
    id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR (17),
    dealership_id INT,
    customer_name VARCHAR(50),
    lease_date DATE,
    monthly_payment DECIMAL(10,2),
    is_signed BOOLEAN,
    contract_length_months INT,
    down_payment DECIMAL(10,2),
    annual_mileage_limit INT,

    FOREIGN KEY(VIN)
    REFERENCES vehicles(VIN),

    FOREIGN KEY(dealership_id)
    REFERENCES dealerships(dealership_id)
);

INSERT INTO dealerships(name, address ,phone)
VALUES
('Mustang Motors', '120 Bow Drive', '704-111-2233'),
('Shelby Performance', '250 Fin Avenue', '704-456-4553'),
('Krown Automotive', '350 Performance Blvd', '704-564-8965'),
('Cobra Motors', '480 Cobra Lane', '704-154-7345'),
('Dark Horse Performance', '570 Mustang Drive', '704-477-9375');

SELECT * FROM dealerships;

INSERT INTO vehicles(VIN, year , make , model , body_style , color , odometer , price , SOLD)
VALUES
('1FA6P8AM0F5301234', 2015, 'Ford', 'Mustang V6', 'Coupe', 'Black', 85000, 14500.00, FALSE),
('1FA6P8CF0J5301235', 2018, 'Ford', 'Mustang GT', 'Coupe', 'Red', 42000, 28500.00, FALSE),
('1FA6P8SJ0L5301236', 2020, 'Ford', 'Shelby GT500', 'Coupe', 'White', 12000, 89500.00, FALSE),
('1FA6P8JZ0G5301237', 2016, 'Ford', 'Shelby GT350', 'Coupe', 'Blue', 24000, 52000.00, TRUE),
('1FA6P8R00R5301238', 2024, 'Ford', 'Mustang Dark Horse', 'Coupe', 'Black', 3500, 68000.00, FALSE),
('1FAFP48Y045301239', 2004, 'Ford', 'SVT Cobra', 'Coupe', 'Silver', 48000, 39000.00, FALSE),
('1ZVBP8CU0D5301240', 2013, 'Ford', 'Boss 302', 'Coupe', 'Orange', 22000, 42500.00, FALSE),
('1ZVBP8JS0C5301241', 2012, 'Ford', 'Shelby GT500', 'Coupe', 'Red', 31000, 46000.00, TRUE),
('1FA6P8R00M5301242', 2021, 'Ford', 'Mustang Mach 1', 'Coupe', 'Gray', 15000, 48500.00, FALSE),
('1ZVHT88S085301243', 2008, 'Ford', 'Shelby GT500KR', 'Coupe', 'Black', 8000, 75000.00, FALSE),
('1FA6P8K00K5301244', 2019, 'Ford', 'Mustang Bullitt', 'Coupe', 'Green', 19000, 39500.00, TRUE),
('1FA6P8CF0H5301245', 2017, 'Ford', 'Roush Stage 3', 'Coupe', 'White', 28000, 45000.00, FALSE),
('1FA6P8CF0N5301246', 2022, 'Ford', 'Mustang GT', 'Coupe', 'Red', 11000, 38000.00, FALSE),
('1FAFP47H0Y5301247', 2000, 'Ford', 'SVT Cobra R', 'Coupe', 'Red', 5000, 95000.00, FALSE),
('1ZVHT82H075301248', 2007, 'Ford', 'Saleen S281', 'Coupe', 'Yellow', 35000, 32000.00, FALSE);

INSERT INTO inventory(dealership_id ,VIN )
VALUES
(1, '1FA6P8AM0F5301234'),
(1, '1FA6P8CF0J5301235'),
(1, '1FA6P8R00M5301242'),

(2, '1FA6P8SJ0L5301236'),
(2, '1ZVHT88S085301243'),

(3, '1FA6P8CF0H5301245'),
(3, '1FA6P8CF0N5301246'),
(3, '1ZVHT82H075301248'),

(4, '1FAFP48Y045301239'),
(4, '1FAFP47H0Y5301247'),

(5, '1FA6P8R00R5301238'),
(5, '1ZVBP8CU0D5301240');

SELECT * FROM inventory;

INSERT INTO sales_contracts(VIN, dealership_id ,customer_name ,sale_date ,sale_price)
VALUES
('1FA6P8JZ0G5301237', 2, 'Marcus Williams', '2026-11-15', 52000.00),
('1ZVBP8JS0C5301241', 2, 'James Carter', '2026-11-22', 46000.00),
('1FA6P8K00K5301244', 3, 'Daniel Brooks', '2026-12-05', 39500.00);

SELECT * FROM sales_contracts;

INSERT INTO lease_contracts(VIN, dealership_id ,customer_name ,
lease_date ,monthly_payment ,is_signed ,contract_length_months 
,down_payment ,annual_mileage_limit )

VALUES
('1FA6P8R00R5301238', 5, 'Anthony Davis', '2026-12-01', 850.00, FALSE, 36, 5000.00, 12000),

('1FA6P8SJ0L5301236', 2, 'Christopher Morgan', '2026-12-05', 1250.00, FALSE, 48, 8000.00, 10000),

('1FA6P8CF0N5301246', 3, 'Jordan Mitchell', '2026-12-10', 550.00, FALSE, 24, 2500.00, 15000);

SELECT * FROM lease_contracts;


USE car_dealership;

SELECT *
FROM dealerships;




