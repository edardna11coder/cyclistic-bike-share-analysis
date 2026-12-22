-- ============================================================================
-- CYCLISTIC BIKE-SHARE ANALYSIS: EXPLORATORY SQL QUERIES (SQLite)
-- ============================================================================

-- Query 1: Overall trip volume, share percentage, and average duration
SELECT
    member_casual,
    COUNT(*) AS total_trips,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM trips_clean), 2) AS pct_of_total,
    ROUND(AVG(ride_length_mins), 2) AS avg_ride_mins
FROM trips_clean
GROUP BY member_casual;

-- Query 2: Trip volume and average duration by day of the week
SELECT
    member_casual,
    day_of_week,
    CASE day_of_week
        WHEN 0 THEN 'Sunday'
        WHEN 1 THEN 'Monday'
        WHEN 2 THEN 'Tuesday'
        WHEN 3 THEN 'Wednesday'
        WHEN 4 THEN 'Thursday'
        WHEN 5 THEN 'Friday'
        WHEN 6 THEN 'Saturday'
    END AS day_name,
    COUNT(*) AS total_trips,
    ROUND(AVG(ride_length_mins), 2) AS avg_ride_mins
FROM trips_clean
GROUP BY member_casual, day_of_week
ORDER BY member_casual, day_of_week;

-- Query 3: Hourly usage patterns throughout the day
SELECT
    member_casual,
    hour_of_day,
    COUNT(*) AS total_trips,
    ROUND(AVG(ride_length_mins), 2) AS avg_ride_mins
FROM trips_clean
GROUP BY member_casual, hour_of_day
ORDER BY member_casual, hour_of_day;

-- Query 4: Monthly seasonality trends
-- Note: Excluded 9 residual trips started in the final minutes of Nov 30, 2025,
-- to display strictly the 12 full months under study (Dec 2025 - Nov 2026).
SELECT
    member_casual,
    year_month,
    COUNT(*) AS total_trips,
    ROUND(AVG(ride_length_mins), 2) AS avg_ride_mins
FROM trips_clean
WHERE year_month >= '2025-12'
GROUP BY member_casual, year_month
ORDER BY member_casual, year_month;

-- Query 5: Bike type preference and share within each user group
SELECT
    member_casual,
    rideable_type,
    COUNT(*) AS total_trips,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY member_casual), 2) AS pct_within_group,
    ROUND(AVG(ride_length_mins), 2) AS avg_ride_mins
FROM trips_clean
GROUP BY member_casual, rideable_type
ORDER BY member_casual, total_trips DESC;

-- Query 6: Top 10 start stations for casual riders
SELECT
    start_station_name,
    COUNT(*) AS casual_trips,
    ROUND(AVG(ride_length_mins), 2) AS avg_ride_mins
FROM trips_clean
WHERE member_casual = 'casual'
    AND start_station_name IS NOT NULL
    AND start_station_name != ''
GROUP BY start_station_name
ORDER BY casual_trips DESC
LIMIT 10;
