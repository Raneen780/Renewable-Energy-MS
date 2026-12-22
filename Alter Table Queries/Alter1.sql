--   Write a query to add a new column named warranty_expiry
--   of type DATE to the EnergyAsset table.

ALTER TABLE EnergyAsset
ADD COLUMN warranty_expiry DATE;
