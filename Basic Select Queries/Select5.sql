--Write a query to display the building_id, name, city, and number_of_floors for buildings located in 'Springfield' 
-- that have more than 3 floors, ordered by number_of_floors in descending order.

SELECT building_id, name, city, number_of_floors
FROM Building
WHERE city = 'Springfield'
  AND number_of_floors > 3
ORDER BY number_of_floors DESC;
