-- HealthFit Patient and Fitness Tracker Database
-- Schema creation script (PostgreSQL 17)

CREATE DATABASE healthfit_db;

-- Connect to healthfit_db before running the statements below.

-- Master list of tracker models
CREATE TABLE tracker (
    tracker_id  SERIAL PRIMARY KEY,
    model_name  TEXT NOT NULL
);

-- Fitness tracker product data
CREATE TABLE fitness_trackers (
    tracker_id            INT PRIMARY KEY REFERENCES tracker(tracker_id),
    brand_name            TEXT,
    device_type           TEXT,
    model_name            TEXT,
    selling_price         TEXT,
    original_price        TEXT,
    display               TEXT,
    rating                NUMERIC,
    strap_material        TEXT,
    average_battery_life  TEXT,
    reviews               TEXT
);

-- One row per available color per tracker model
CREATE TABLE tracker_colors (
    tracker_id  INT REFERENCES tracker(tracker_id),
    color       TEXT,
    PRIMARY KEY (tracker_id, color)
);

-- Patient medical records
CREATE TABLE medical_records (
    patient_id             INT PRIMARY KEY,
    first_name             TEXT,
    last_name              TEXT,
    date_of_birth          DATE,
    gender                 TEXT,
    medical_conditions     TEXT,
    medications            TEXT,
    last_appointment_date  DATE,
    tracker                TEXT,
    tracker_id             INT REFERENCES tracker(tracker_id)
);

-- One row per allergy per patient
CREATE TABLE patient_allergies (
    patient_id  INT REFERENCES medical_records(patient_id),
    allergy     TEXT,
    PRIMARY KEY (patient_id, allergy)
);
