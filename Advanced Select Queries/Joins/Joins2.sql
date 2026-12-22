-- Write a query to display the employee's concatenated full name (first_name and last_name aliased as engineer_name), license_no, and hours_spent 
-- on tasks by joining the Employee, Maintenance_Engineer, and performs tables.

select concat_ws(' ',e.first_name,e.last_name) as engineer_name , pr.hours_spent , me.license_no
from employee e
join performs pr ON pr.eng_id = e.staff_id
join maintenance_engineer me ON e.staff_id = me.staff_id;