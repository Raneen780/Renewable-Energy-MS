-- Write a query to display the asset_id, name, and install_date
-- for all energy assets installed after '2022-01-01' that have a status of 'active'.

SELECT asset_id, name, install_date
FROM EnergyAsset
WHERE install_date > '2022-01-01'
AND status = 'active';
