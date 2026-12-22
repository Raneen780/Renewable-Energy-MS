-- Write a query to display the task_type and the count of distinct assets (aliased as distinct_assets_serviced) 
-- from the Maintenance_Task table for tasks costing more than 300.
--  Group the results by task_type.

SELECT task_type,
       COUNT(DISTINCT asset_id) AS distinct_assets_serviced
FROM Maintenance_Task
WHERE cost > 300
GROUP BY task_type;