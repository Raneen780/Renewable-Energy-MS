create table employee_phone (
  staff_id INT not null,
  phone_number VARCHAR(20) not null,
  constraint employee_phone_pk primary key (staff_id, phone_number),
  constraint employee_phone_fk foreign key (staff_id) 
  references Employee(staff_id) 
  on delete cascade on update cascade
);