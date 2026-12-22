create table Engineer_Speciality (
  staff_id INT not null,
  speciality VARCHAR(100) not null,
  constraint engineer_speciality_pk primary key (staff_id, speciality),
  constraint engineer_speciality_fk 
  foreign key (staff_id) 
  references Maintenance_Engineer(staff_id) 
  on delete cascade on update cascade
);