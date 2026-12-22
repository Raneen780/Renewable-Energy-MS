-- Write a query to display the asset name from EnergyAsset and its corresponding panel_count from SolarArray 
-- using a LEFT JOIN for assets installed after '2022-01-01'.

select ea.name , sa.panel_count
from energyasset ea
left join solararray sa ON ea.asset_id = sa.id
where  ea.install_date > '2022-01-01';