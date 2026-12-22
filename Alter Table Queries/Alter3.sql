--	Write a query to add a check constraint named chk_panel_count
--  to the SolarArray table to ensure panel_count is greater than 0.

ALTER TABLE SolarArray
ADD CONSTRAINT chk_panel_count CHECK (panel_count > 0);