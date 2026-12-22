CREATE TABLE Reading (
    meter_id     INT(50) NOT NULL,
    reading_time TIMESTAMP   NOT NULL,
    energy_kwh   DECIMAL(12, 3) NOT NULL CHECK (energy_kwh >= 0),
    CONSTRAINT PK_Reading PRIMARY KEY (meter_id, reading_time),
    CONSTRAINT FK_Reading_Meter FOREIGN KEY (meter_id) REFERENCES Meter(meter_id)
);
