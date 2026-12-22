-- Write a query to display the asset_id, name, and rated_power_kw of all energy assets whose rated_power_kw is 
-- strictly greater than the average rated_power_kw of all assets in the EnergyAsset table.

SELECT asset_id, name, rated_power_kw
FROM EnergyAsset
WHERE rated_power_kw > (
  SELECT AVG(rated_power_kw)
  FROM EnergyAsset
);