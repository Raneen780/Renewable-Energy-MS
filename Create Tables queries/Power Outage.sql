CREATE TABLE Power_Outage (
    outage_id         INT PRIMARY KEY,
    building_id       INT NOT NULL,
    start_time        TIMESTAMP NOT NULL,
    end_time          TIMESTAMP NULL,
    cause             VARCHAR(255) NOT NULL,
    CONSTRAINT FK_Power_Outage_Building FOREIGN KEY (building_id) REFERENCES Building(building_id),
    CONSTRAINT CHK_Outage_Times CHECK (end_time IS NULL OR end_time >= start_time)
);