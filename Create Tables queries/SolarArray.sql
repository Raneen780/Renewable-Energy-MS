CREATE TABLE SolarArray (
    id           INT PRIMARY KEY,
    panel_count  INT NOT NULL,
    mounting     VARCHAR(50) NOT NULL CHECK (mounting IN ('ROOF', 'GROUND', 'CARPORT', 'FIXED_TILT', 'TRACKING')),
    FOREIGN KEY (id) REFERENCES EnergyAsset(asset_id)
);