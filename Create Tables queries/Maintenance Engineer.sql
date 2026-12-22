create table Maintenance_Engineer (
  staff_id INT not null,
  license_no VARCHAR(50) UNIQUE not null,
  constraint maintenance_engineer_pk primary key (staff_id),
  constraint maintenance_engineer_fk 
  foreign key (staff_id) 
  references Employee(staff_id) 
  on delete cascade on update cascade
);