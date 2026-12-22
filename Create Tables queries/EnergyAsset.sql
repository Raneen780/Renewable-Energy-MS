CREATE TABLE EnergyAsset (
    asset_id        INT PRIMARY KEY,
    building_id     INT NOT NULL,
    name            VARCHAR(100) NOT NULL,
    rated_power_kw  DECIMAL(10,2) NOT NULL,
    install_date    DATE DEFAULT CURRENT_DATE,
    status          VARCHAR(20) CHECK (status IN ('active', 'maintenance', 'retired')),

    FOREIGN KEY (building_id) REFERENCES Building(building_id)
);