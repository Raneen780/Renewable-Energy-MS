-- 3.	Write a query to update the charge_level_pct
--      to 95 and load_kw to 45.00 for the battery with id = 206.

UPDATE Battery
SET charge_level_pct = 95,
    load_kw = 45.00
WHERE id = 206;