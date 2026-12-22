-- Write a query using UNION to display a single combined list of staff_id values (aliased as technical_staff_id)
-- from both the Energy_Manager and Maintenance_Engineer tables.

SELECT staff_id AS technical_staff_id
FROM Energy_Manager
UNION
SELECT staff_id AS technical_staff_id
FROM Maintenance_Engineer;