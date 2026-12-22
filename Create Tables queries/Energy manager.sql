create table Energy_Manager (
  staff_id INT not null,
  certification VARCHAR(100),
  constraint energy_manager_pk primary key (staff_id),
  constraint energy_manager_fk 
  foreign key (staff_id) 
  references Employee(staff_id) 
  on delete cascade on update cascade
);