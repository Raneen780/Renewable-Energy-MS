CREATE TABLE Generator (
    id              INT PRIMARY KEY,
    fuel_type       VARCHAR(100) NOT NULL 
                    CHECK (fuel_type IN ('DIESEL', 'GAS', 'BIOGAS', 'HYDROGEN')),
    last_test_date  DATE NOT NULL CHECK (last_test_date <= CURRENT_DATE),
    FOREIGN KEY (id) REFERENCES EnergyAsset(asset_id)
);