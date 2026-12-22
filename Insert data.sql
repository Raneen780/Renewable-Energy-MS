-- ============================================================
-- 1. Employee (5 records)
-- ============================================================
INSERT INTO Employee (staff_id, first_name, last_name, email, hire_date)
VALUES
  (101, 'Alice', 'Smith', 'asmith@hospital.org', '2020-03-15'),
  (102, 'Bob', 'Jones', 'bjones@hospital.org', '2021-06-01'),
  (103, 'Charlie', 'Brown', 'cbrown@hospital.org', '2019-11-10'),
  (104, 'Diana', 'Prince', 'dprince@hospital.org', '2022-01-20'),
  (105, 'Evan', 'Wright', 'ewright@hospital.org', '2023-04-12');

-- ============================================================
-- 2. Employee_Phone (5 records)
-- ============================================================
INSERT INTO Employee_Phone (staff_id, phone_number)
VALUES
  (101, '+1-555-0192'),
  (101, '+1-555-0193'),
  (102, '+1-555-0244'),
  (103, '+1-555-0388'),
  (104, '+1-555-0411');

-- ============================================================
-- 3. Energy_Manager (5 records)
-- ============================================================
INSERT INTO Energy_Manager (staff_id, certification)
VALUES
  (101, 'Certified Energy Manager (CEM)'),
  (102, 'LEED Accredited Professional'),
  (103, 'Certified Energy Auditor (CEA)'),
  (104, 'Energy Management Professional'),
  (105, 'ISO 50001 Lead Auditor');

-- ============================================================
-- 4. Maintenance_Engineer (5 records)
-- ============================================================
INSERT INTO Maintenance_Engineer (staff_id, license_no)
VALUES
  (101, 'ENG-LIC-88391'),
  (102, 'ENG-LIC-88392'),
  (103, 'ENG-LIC-99401'),
  (104, 'ENG-LIC-10293'),
  (105, 'ENG-LIC-55201');

-- ============================================================
-- 5. Engineer_Speciality (5 records)
-- ============================================================
INSERT INTO Engineer_Speciality (staff_id, speciality)
VALUES
  (101, 'Energy Monitoring Systems'),
  (102, 'Solar Photovoltaic Systems'),
  (103, 'High-Voltage Grid Management'),
  (104, 'Diesel Generator Systems'),
  (105, 'HVAC & Power Systems');

-- ============================================================
-- 6. Building (5 records)
-- ============================================================
INSERT INTO Building (building_id, staff_id, name, number_of_floors, city, street, postal_code)
VALUES
  (1, 101, 'St. Jude Main Pavilion', 5, 'Springfield', '742 Evergreen Terrace', '97477'),
  (2, 101, 'West Wing Surgical Center', 4, 'Springfield', '744 Evergreen Terrace', '97477'),
  (3, 103, 'Emergency Care Tower', 6, 'Springfield', '120 Hospital Way', '97477'),
  (4, 103, 'Pediatric & Maternity Hub', 3, 'Springfield', '124 Hospital Way', '97477'),
  (5, 105, 'Outpatient & Research Lab', 4, 'Springfield', '500 Innovation Blvd', '97477');

-- ============================================================
-- 7. Department (5 records, Composite PK: building_id + dept_no)
-- ============================================================
INSERT INTO Department (building_id, dept_no, dept_name, floor, area_m2, bed_count)
VALUES
  (1, 1, 'Intensive Care Unit (ICU)', 2, 450.00, 20),
  (1, 2, 'Cardiology Department', 3, 380.00, 15),
  (2, 1, 'Surgical Suites & OR', 1, 600.00, 10),
  (3, 1, 'Emergency Room (ER)', 1, 800.00, 30),
  (4, 1, 'Neonatal ICU (NICU)', 2, 350.00, 12);

-- ============================================================
-- 8. Equipment (5 records)
-- ============================================================
INSERT INTO Equipment (equipment_id, building_id, dept_no, name, equipment_type, power_rating_kw, operating_hours_per_day)
VALUES
  (501, 1, 2, 'MRI Scanner Unit A', 'Medical Imaging', 50.00, 16.00),
  (502, 3, 1, 'CT Scanner Unit B', 'Medical Imaging', 45.00, 14.00),
  (503, 2, 1, 'Surgical Sterilizer Autoclave', 'Sterilization', 30.00, 10.00),
  (504, 1, 1, 'Central Ventilator Bank', 'Life Support', 25.00, 24.00),
  (505, 4, 1, 'NICU Incubator Array', 'Pediatric Support', 15.00, 24.00);

-- ============================================================
-- 9. EnergyAsset (15 records to supply subclasses)
-- ============================================================
INSERT INTO EnergyAsset (asset_id, building_id, name, rated_power_kw, install_date, status)
VALUES
  -- Solar Arrays (201-205)
  (201, 1, 'Rooftop Solar Array Alpha', 120.00, '2022-01-10', 'active'),
  (202, 5, 'Ground Solar Farm Bravo', 250.00, '2023-05-15', 'active'),
  (203, 2, 'West Wing Rooftop Solar', 80.00, '2022-08-20', 'active'),
  (204, 3, 'ER Canopy Solar Array', 60.00, '2023-02-11', 'maintenance'),
  (205, 4, 'Maternity Solar Array', 95.00, '2021-11-05', 'active'),
  -- Batteries (206-210)
  (206, 1, 'Main BESS Lithium Reserve 1', 100.00, '2023-09-01', 'active'),
  (207, 3, 'ER Backup Battery Bank 2', 75.00, '2024-02-10', 'active'),
  (208, 2, 'Surgical Battery System B3', 110.00, '2023-06-14', 'active'),
  (209, 4, 'Pediatric Emergency BESS', 50.00, '2022-10-30', 'maintenance'),
  (210, 5, 'Research Lab Storage Unit', 120.00, '2024-01-15', 'active'),
  -- Generators (211-215)
  (211, 3, 'Emergency Diesel Generator G1', 500.00, '2020-03-15', 'active'),
  (212, 2, 'Auxiliary Gas Generator G2', 300.00, '2021-11-20', 'active'),
  (213, 1, 'Main Pavilion Backup Diesel', 600.00, '2019-05-10', 'active'),
  (214, 4, 'Maternity Biogas Generator G3', 250.00, '2022-04-18', 'maintenance'),
  (215, 5, 'Lab Clean Hydrogen Generator', 200.00, '2023-12-01', 'active');

-- ============================================================
-- 10. SolarArray (5 records)
-- ============================================================
INSERT INTO SolarArray (id, panel_count, mounting)
VALUES
  (201, 300, 'ROOF'),
  (202, 620, 'GROUND'),
  (203, 200, 'ROOF'),
  (204, 150, 'CARPORT'),
  (205, 240, 'FIXED_TILT');

-- ============================================================
-- 11. Battery (5 records)
-- ============================================================
INSERT INTO Battery (id, capacity, charge_level_pct, load_kw)
VALUES
  (206, 400.00, 95, 50.00),
  (207, 250.00, 88, 35.00),
  (208, 350.00, 92, 40.00),
  (209, 180.00, 75, 20.00),
  (210, 450.00, 99, 60.00);

-- ============================================================
-- 12. Generator (5 records)
-- ============================================================
INSERT INTO Generator (id, fuel_type, last_test_date)
VALUES
  (211, 'DIESEL', '2026-11-30'),
  (212, 'GAS', '2026-12-05'),
  (213, 'DIESEL', '2026-11-15'),
  (214, 'BIOGAS', '2026-10-20'),
  (215, 'HYDROGEN', '2026-12-01');

-- ============================================================
-- 13. meter (5 records with Either-Or constraint)
-- ============================================================
INSERT INTO meter (meter_id, meter_type, install_date, building_id, dept_no, asset_id)
VALUES
  (301, 'Digital Smart Meter', '2022-01-15', NULL, NULL, 201),
  (302, 'BESS Power Meter', '2023-09-05', NULL, NULL, 206),
  (303, 'Generator Output Meter', '2020-03-20', NULL, NULL, 211),
  (304, 'Department Sub-Meter ICU', '2021-04-10', 1, 1, NULL),
  (305, 'Department Sub-Meter ER', '2022-08-12', 3, 1, NULL);

-- ============================================================
-- 14. Reading (5 records, Composite PK: meter_id + reading_time)
-- ============================================================
INSERT INTO Reading (meter_id, reading_time, energy_kwh)
VALUES
  (301, '2026-12-16 10:00:00', 85.500),
  (301, '2026-12-16 11:00:00', 92.100),
  (302, '2026-12-16 10:00:00', 45.000),
  (303, '2026-12-16 10:00:00', 0.000),
  (304, '2026-12-16 10:00:00', 110.250);

-- ============================================================
-- 15. Power_Outage (5 records)
-- ============================================================
INSERT INTO Power_Outage (outage_id, building_id, start_time, end_time, cause)
VALUES
  (601, 1, '2026-12-15 14:00:00', '2026-12-15 15:30:00', 'Grid Transformer Failure'),
  (602, 3, '2026-12-10 08:15:00', '2026-12-10 09:00:00', 'Substation Lightning Strike'),
  (603, 2, '2026-11-20 18:00:00', '2026-11-20 19:45:00', 'Severe Storm Damage'),
  (604, 4, '2026-11-05 02:00:00', '2026-11-05 03:15:00', 'Scheduled Grid Maintenance'),
  (605, 5, '2026-10-12 11:30:00', '2026-10-12 12:00:00', 'Feeder Line Trip');

-- ============================================================
-- 16. Maintenance_Task (5 records)
-- ============================================================
INSERT INTO Maintenance_Task (task_id, asset_id, task_date, task_type, description, cost)
VALUES
  (401, 201, '2026-12-10', 'Preventive Maintenance', 'Cleaned panels and inspected inverter wiring', 350.00),
  (402, 206, '2026-12-11', 'Battery Calibration', 'Tested state-of-health and cell balancing', 500.00),
  (403, 211, '2026-12-12', 'Generator Load Test', 'Ran 2-hour full load testing', 750.00),
  (404, 202, '2026-12-13', 'Panel Alignment Check', 'Inspected ground mounts and tracking motor', 280.00),
  (405, 212, '2026-12-14', 'Filter Replacement', 'Replaced oil and fuel filters on generator G2', 420.00);

-- ============================================================
-- 17. performs (5 records, Maintenance_Engineer <-> Maintenance_Task)
-- ============================================================
INSERT INTO performs (eng_id, task_id, hours_spent)
VALUES
  (102, 401, 3.50),
  (103, 402, 4.00),
  (104, 403, 5.00),
  (102, 404, 2.50),
  (105, 405, 3.00);

-- ============================================================
-- 18. covers (5 records, Power_Outage <-> EnergyAsset)
-- ============================================================
INSERT INTO covers (asset_id, outage_id, energy_supplied_kwh)
VALUES
  (201, 601, 180.00),
  (206, 601, 120.00),
  (207, 602, 65.00),
  (211, 602, 350.00),
  (212, 603, 280.00);
