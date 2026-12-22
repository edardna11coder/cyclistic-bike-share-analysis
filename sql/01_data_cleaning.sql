-- ============================================================================
-- CYCLISTIC BIKE-SHARE ANALYSIS: DATA CLEANING & TRANSFORMATION (SQLite)
-- Period: December 2025 – November 2026
-- Initial records (trips_all): 6,386,317 | Clean records (trips_clean): 6,221,953
-- ============================================================================

-- 1. Create clean table removing duplicates and anomalous durations (< 1 min or > 24 hrs)
CREATE TABLE trips_clean AS
SELECT
    ride_id,
    rideable_type,
    started_at,
    ended_at,
    start_station_name,
    start_station_id,
    end_station_name,
    end_station_id,
    start_lat,
    start_lng,
    end_lat,
    end_lng,
    member_casual,
    -- Derived temporal columns
    ROUND((JULIANDAY(ended_at) - JULIANDAY(started_at)) * 1440, 2) AS ride_length_mins,
    CAST(STRFTIME('%w', started_at) AS INTEGER) AS day_of_week,
    STRFTIME('%Y-%m', started_at) AS year_month,
    CAST(STRFTIME('%H', started_at) AS INTEGER) AS hour_of_day
FROM trips_all
WHERE
    ROUND((JULIANDAY(ended_at) - JULIANDAY(started_at)) * 1440, 2) >= 1
    AND ROUND((JULIANDAY(ended_at) - JULIANDAY(started_at)) * 1440, 2) <= 1440
GROUP BY ride_id;

-- 2. Verify final clean row count (Expected: 6,221,953)
SELECT COUNT(*) AS valid_trips FROM trips_clean;
