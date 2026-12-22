-- 2.	Write a query to increase the cost of all maintenance tasks 
--      in the Maintenance_Task table where task_type is 'Preventive Maintenance' by 10%.

UPDATE Maintenance_Task
SET cost = cost * 1.10
WHERE task_type = 'Preventive Maintenance';