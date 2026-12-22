-- Write a query to display the staff_id, first_name, and last_name of all employees 
-- whose staff_id is in the Maintenance_Engineer table and whose last_name is not 'Smith'.

SELECT staff_id, first_name, last_name
FROM Employee
WHERE staff_id IN (
  SELECT staff_id
  FROM Maintenance_Engineer
)
AND last_name <> 'Smith';
