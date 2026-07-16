-- Query optimization
-- Each query was profiled with EXPLAIN ANALYZE, an index was added,
-- and the query was profiled again to confirm the improvement.

-- Query 1: average rating by brand
EXPLAIN ANALYZE
SELECT brand_name, ROUND(AVG(rating), 2) AS average_rating
FROM fitness_trackers
GROUP BY brand_name
ORDER BY average_rating DESC;

CREATE INDEX idx_fitness_brand_rating
ON fitness_trackers (brand_name, rating);

EXPLAIN ANALYZE
SELECT brand_name, ROUND(AVG(rating), 2) AS average_rating
FROM fitness_trackers
GROUP BY brand_name
ORDER BY average_rating DESC;

-- Query 2: most common tracker among patients
EXPLAIN ANALYZE
SELECT ft.brand_name, ft.model_name, COUNT(*) AS patient_tracker_count
FROM fitness_trackers ft
JOIN medical_records mr ON ft.tracker_id = mr.tracker_id
GROUP BY ft.brand_name, ft.model_name
ORDER BY ft.brand_name, patient_tracker_count DESC;

CREATE INDEX idx_medical_records_tracker_id
ON medical_records (tracker_id);

EXPLAIN ANALYZE
SELECT ft.brand_name, ft.model_name, COUNT(*) AS patient_tracker_count
FROM fitness_trackers ft
JOIN medical_records mr ON ft.tracker_id = mr.tracker_id
GROUP BY ft.brand_name, ft.model_name
ORDER BY ft.brand_name, patient_tracker_count DESC;

-- Query 3: patients with low rated devices
EXPLAIN ANALYZE
SELECT mr.first_name, mr.last_name, ft.brand_name, ft.model_name, ft.rating
FROM medical_records mr
JOIN fitness_trackers ft ON mr.tracker_id = ft.tracker_id
WHERE ft.rating < 3.5;

CREATE INDEX idx_fitness_tracker_id_rating
ON fitness_trackers (tracker_id, rating);

EXPLAIN ANALYZE
SELECT mr.first_name, mr.last_name, ft.brand_name, ft.model_name, ft.rating
FROM medical_records mr
JOIN fitness_trackers ft ON mr.tracker_id = ft.tracker_id
WHERE ft.rating < 3.5;
