CREATE TABLE Maintenance_Task (
    task_id      INT PRIMARY KEY,
    asset_id     INT NOT NULL,
    task_date    DATE NOT NULL,
    task_type    VARCHAR(50) NOT NULL,
    description  TEXT,
    cost         DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (cost >= 0),
    CONSTRAINT FK_Maintenance_Task_EnergyAsset FOREIGN KEY (asset_id) REFERENCES EnergyAsset(asset_id)
);
