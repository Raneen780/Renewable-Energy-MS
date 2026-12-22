CREATE TABLE Battery (
    id                INT PRIMARY KEY,
    capacity          DECIMAL(10,2) NOT NULL,
    charge_level_pct  INT NOT NULL CHECK (charge_level_pct BETWEEN 0 AND 100),
    load_kw DECIMAL(10,2),
    backup_hours DECIMAL(10,2) GENERATED ALWAYS AS (
        (capacity * charge_level_pct / 100) / load_kw
    ) STORED,

    FOREIGN KEY (id) REFERENCES EnergyAsset(asset_id)
);