SELECT * FROM dealerships;

SELECT vehicles.*
FROM vehicles
INNER JOIN inventory
ON vehicles.VIN = inventory.VIN
WHERE inventory.dealership_id = 2;

SELECT *
FROM vehicles
WHERE VIN = '1FA6P8SJ0L5301236';

SELECT dealerships.*
FROM dealerships
INNER JOIN inventory
ON dealerships.dealership_id = inventory.dealership_id
WHERE inventory.VIN = '1FA6P8SJ0L5301236';


SELECT DISTINCT dealerships.*
FROM dealerships
INNER JOIN inventory
ON dealerships.dealership_id = inventory.dealership_id
INNER JOIN vehicles
ON inventory.VIN = vehicles.VIN
WHERE vehicles.color = 'Red'
AND vehicles.make = 'Ford'
AND vehicles.model LIKE 'Mustang%';


SELECT *
FROM sales_contracts
WHERE dealership_id = 2
AND sale_date BETWEEN '2026-11-01' AND '2026-11-30';