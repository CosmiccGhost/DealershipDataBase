USE car_dealership;



SELECT vehicles.*
FROM dealerships
JOIN inventory
    ON dealerships.dealership_id = inventory.dealership_id
JOIN vehicles
    ON inventory.VIN = vehicles.VIN
WHERE dealerships.name = 'Mustang Motors';



SELECT *
FROM vehicles
WHERE VIN = '1FA6P8AM0F5301234';



SELECT dealerships.*
FROM dealerships
JOIN inventory
    ON dealerships.dealership_id = inventory.dealership_id
WHERE inventory.VIN = '1FA6P8AM0F5301234';



SELECT DISTINCT dealerships.*
FROM dealerships
JOIN inventory
    ON dealerships.dealership_id = inventory.dealership_id
JOIN vehicles
    ON inventory.VIN = vehicles.VIN
WHERE vehicles.make = 'Ford'
    AND vehicles.model LIKE 'Mustang%'
    AND vehicles.color = 'Red'
    AND vehicles.SOLD = FALSE;



SELECT dealerships.name,
       sales_contracts.*,
       vehicles.year,
       vehicles.make,
       vehicles.model
FROM sales_contracts
JOIN dealerships
    ON sales_contracts.dealership_id = dealerships.dealership_id
JOIN vehicles
    ON sales_contracts.VIN = vehicles.VIN
WHERE dealerships.name = 'Shelby Performance'
    AND sales_contracts.sale_date
    BETWEEN '2026-11-01' AND '2026-11-30';



SELECT dealerships.name AS dealership_name,
       COUNT(sales_contracts.id) AS total_vehicles_sold,
       COALESCE(SUM(sales_contracts.sale_price), 0) AS total_revenue,
       COALESCE(AVG(sales_contracts.sale_price), 0) AS average_sale_price
FROM dealerships
LEFT JOIN sales_contracts
    ON dealerships.dealership_id = sales_contracts.dealership_id
GROUP BY dealerships.dealership_id, dealerships.name
ORDER BY total_revenue DESC;