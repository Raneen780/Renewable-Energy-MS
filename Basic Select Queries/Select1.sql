-- Write a query to display unique equipment types from the 
-- Equipment table in uppercase, giving the column the alias unique_equipment_type.

SELECT DISTINCT UPPER(equipment_type) AS unique_equipment_type
FROM Equipment;