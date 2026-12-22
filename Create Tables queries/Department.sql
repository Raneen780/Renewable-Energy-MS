create table Department (
  building_id INT not null,
  dept_no INT not null,
  dept_name VARCHAR(120) not null,
  floor INT,
  area_m2 DECIMAL(10, 2) check (area_m2 >= 0),
  bed_count INT check (bed_count >= 0),
  primary key (building_id, dept_no),
  foreign KEY (building_id) references Building (building_id) on delete CASCADE on update CASCADE
);