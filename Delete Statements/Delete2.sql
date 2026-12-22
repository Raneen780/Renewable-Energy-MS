-- 	Write a query to delete all equipment from 
--  the Equipment table located in dept_no = 1 that have operating_hours_per_day less than 5.
DELETE FROM Equipment
WHERE dept_no = 1
  AND operating_hours_per_day < 5;