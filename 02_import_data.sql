-- Load source CSV files into staging tables, then populate the normalized schema.
-- File paths reflect a local Windows environment; adjust as needed.

-- Staging load: fitness tracker product data
COPY fitness_trackers (brand_name, device_type, model_name, selling_price,
                       original_price, display, rating, strap_material,
                       average_battery_life, reviews)
FROM 'C:/tmp/fitness_trackers.csv'
DELIMITER ',' CSV HEADER;

-- Staging load: patient medical records
COPY medical_records (patient_id, first_name, last_name, date_of_birth, gender,
                      medical_conditions, medications, last_appointment_date, tracker)
FROM 'C:/tmp/medical_records.csv'
DELIMITER ',' CSV HEADER;

-- After loading, allergies were split out of medical_records into
-- patient_allergies, and tracker model names were extracted into the
-- tracker table so both fact tables reference tracker_id.
