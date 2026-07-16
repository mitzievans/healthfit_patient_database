-- Business analysis queries

-- 1. Which device brands have the highest average customer rating?
SELECT
    brand_name,
    ROUND(AVG(rating), 2) AS average_rating
FROM fitness_trackers
GROUP BY brand_name
ORDER BY average_rating DESC;

-- 2. Which tracker models are most commonly worn by patients?
SELECT
    ft.brand_name,
    ft.model_name,
    COUNT(*) AS patient_tracker_count
FROM fitness_trackers ft
JOIN medical_records mr ON ft.tracker_id = mr.tracker_id
GROUP BY ft.brand_name, ft.model_name
ORDER BY ft.brand_name, patient_tracker_count DESC;

-- 3. Which patients are using devices rated below 3.5?
--    These patients may benefit from an upgrade recommendation.
SELECT
    mr.first_name,
    mr.last_name,
    ft.brand_name,
    ft.model_name,
    ft.rating
FROM medical_records mr
JOIN fitness_trackers ft ON mr.tracker_id = ft.tracker_id
WHERE ft.rating < 3.5;
