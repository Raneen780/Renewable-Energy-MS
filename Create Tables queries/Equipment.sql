create table Equipment (
  equipment_id INT primary key,
  building_id INT not null,
  dept_no INT not null,
  name VARCHAR(120) not null,
  equipment_type VARCHAR(80),
  power_rating_kw DECIMAL(10, 2) check (power_rating_kw >= 0),
  operating_hours_per_day DECIMAL(6, 2) check (operating_hours_per_day >= 0),
daily_energy_kwh DECIMAL(12, 2) GENERATED ALWAYS AS (power_rating_kw * operating_hours_per_day) STORED,
  foreign KEY (building_id, dept_no) references Department (building_id, dept_no) on delete CASCADE on update CASCADE
);