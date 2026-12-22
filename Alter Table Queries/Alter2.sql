-- 	Write a query to modify the data type of the
--  description column in the Maintenance_Task table to VARCHAR(250).

ALTER TABLE Maintenance_Task
ALTER COLUMN description TYPE VARCHAR(250);