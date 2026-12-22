-- 1.	Write a query to update the status 
--      of the energy asset named 'ER Canopy Solar Array' to 'active'.

UPDATE EnergyAsset
SET status = 'active'
WHERE name = 'ER Canopy Solar Array';