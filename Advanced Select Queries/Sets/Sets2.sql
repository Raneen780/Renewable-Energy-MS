-- Write a query using EXCEPT (or MINUS) to display the staff_id values of employees who are registered 
-- in the Energy_Manager table but NOT in the Maintenance_Engineer table.

SELECT staff_id
FROM Energy_Manager
EXCEPT
SELECT staff_id
FROM Maintenance_Engineer;