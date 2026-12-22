create table employee (
  staff_id INT not null,
  first_name VARCHAR(50) not null,
  last_name VARCHAR(50) not null,
  email VARCHAR(120) UNIQUE not null,
  hire_date date,
  constraint employee_pry primary key (staff_id)
);