-- Write a query to display the building_id and the average rated_power_kw (aliased as avg_power) rounded to 2 decimal places for active energy assets in the EnergyAsset table. 
-- Group the results by building_id and display only buildings where the average rated power is greater than 100.

SELECT building_id,
       ROUND(AVG(rated_power_kw)::numeric, 2) AS avg_power
FROM EnergyAsset
WHERE status = 'active'
GROUP BY building_id
HAVING AVG(rated_power_kw) > 100;