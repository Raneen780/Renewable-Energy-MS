-- Write a query to display the staff_id, first_name, and the character length of the
-- email column (aliased as email_length) for all employees whose last_name starts with 'S'.

select staff_id,first_name, LENGTH(email) as email_length
from employee
where last_name like 'S%';