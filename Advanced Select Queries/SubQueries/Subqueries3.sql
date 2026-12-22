-- Write a query to display the outage_id, building_id, and cause from the
-- Power_Outage table for power outages that do NOT exist in the covers table.

SELECT outage_id, building_id, cause
FROM Power_Outage po
WHERE NOT exists (
  SELECT *
  FROM covers c
  WHERE c.outage_id = po.outage_id
);
