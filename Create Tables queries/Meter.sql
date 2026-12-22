CREATE TABLE meter (
  meter_id INT PRIMARY KEY,
  meter_type VARCHAR(100) NOT NULL,
  install_date DATE NOT NULL,
  building_id INT,
  dept_no INT,
  asset_id INT,
  FOREIGN KEY (building_id, dept_no) REFERENCES department(building_id, dept_no),
  FOREIGN KEY (asset_id) REFERENCES EnergyAsset(asset_id),
  CONSTRAINT check_meter_target CHECK (
    (asset_id IS NOT NULL AND building_id IS NULL AND dept_no IS NULL)
    OR
    (asset_id IS NULL AND building_id IS NOT NULL AND dept_no IS NOT NULL)
  )
);