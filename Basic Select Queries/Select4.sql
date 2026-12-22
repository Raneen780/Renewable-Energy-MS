-- Write a query to display asset_id, name, rated_power_kw rounded to 1 decimal place, and a label 
-- showing 'High Capacity' if rated_power_kw is greater than 150, otherwise 'Standard Capacity'.

SELECT asset_id,
       name,
       ROUND(rated_power_kw::numeric, 1) AS rated_power_kw,
       CASE
           WHEN rated_power_kw > 150 THEN 'High Capacity'
           ELSE 'Standard Capacity'
       END AS capacity_label
FROM EnergyAsset;