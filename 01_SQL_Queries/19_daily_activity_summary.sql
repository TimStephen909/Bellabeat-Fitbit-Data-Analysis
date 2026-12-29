-- =====================================================
-- Bellabeat Capstone Project
-- File: 19_daily_activity_summary.sql
-- Stage: Analyze (Daily Activity Analysis)
-- =====================================================

-- PURPOSE:
-- Summarise daily activity patterns among Fitbit users.

-- OBJECTIVE:
-- Calculate the average, minimum, and maximum values
-- for key daily activity measurements.

-- QUERY:

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT Id) AS unique_users,

    ROUND(AVG(TotalSteps), 2) AS avg_daily_steps,
    MIN(TotalSteps) AS min_daily_steps,
    MAX(TotalSteps) AS max_daily_steps,

    ROUND(AVG(TotalDistance), 2) AS avg_daily_distance,
    MIN(TotalDistance) AS min_daily_distance,
    MAX(TotalDistance) AS max_daily_distance,

    ROUND(AVG(Calories), 2) AS avg_daily_calories,
    MIN(Calories) AS min_daily_calories,
    MAX(Calories) AS max_daily_calories,

    ROUND(AVG(VeryActiveMinutes), 2) AS avg_very_active_minutes,
    ROUND(AVG(FairlyActiveMinutes), 2) AS avg_fairly_active_minutes,
    ROUND(AVG(LightlyActiveMinutes), 2) AS avg_lightly_active_minutes,
    ROUND(AVG(SedentaryMinutes), 2) AS avg_sedentary_minutes

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`;