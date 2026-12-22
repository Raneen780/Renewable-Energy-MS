create table Building (
  building_id INT not null,
  staff_id INT not null,
  name VARCHAR(120) not null,
  number_of_floors INT,
  city VARCHAR(20),
  street VARCHAR(20),
  postal_code VARCHAR(20),
  primary key (building_id),
  foreign KEY (staff_id) references EnergyManager (staff_id) on delete CASCADE on update CASCADE
);