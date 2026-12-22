CREATE TABLE Covers (
    asset_id             INT NOT NULL,
    outage_id            INT NOT NULL,
    energy_supplied_kwh  DECIMAL(10,2) NOT NULL CHECK (energy_supplied_kwh >= 0),

    PRIMARY KEY (asset_id, outage_id),
    FOREIGN KEY (asset_id)  REFERENCES EnergyAsset(asset_id),
    FOREIGN KEY (outage_id) REFERENCES Power_Outage(outage_id)
);