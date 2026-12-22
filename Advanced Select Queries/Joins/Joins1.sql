--  Write a query to display the building name, dept_no, and dept_name by joining the Building
--  and Department tables for all departments located on floor 2 or higher.

select b.name ,d.dept_no,d.dept_name 
from department d
join building b ON d.building_id = b.building_id
where d.floor >= 2;