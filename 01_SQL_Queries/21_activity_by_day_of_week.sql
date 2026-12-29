-- =====================================================
-- Bellabeat Capstone Project
-- File: 21_activity_by_day_of_week.sql
-- Stage: Analyze (Daily Activity Analysis)
-- =====================================================

-- PURPOSE:
-- Analyse daily activity patterns across the days
-- of the week.

-- OBJECTIVE:
-- Compare average steps, distance and calories
-- recorded on each day of the week.

-- QUERY:

SELECT
    FORMAT_DATE('%A', ActivityDate) AS day_of_week,

    EXTRACT(DAYOFWEEK FROM ActivityDate) AS day_number,

    COUNT(*) AS total_records,

    ROUND(AVG(TotalSteps), 2) AS avg_steps,

    ROUND(AVG(TotalDistance), 2) AS avg_distance,

    ROUND(AVG(Calories), 2) AS avg_calories

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`

GROUP BY
    day_of_week,
    day_number
ORDER BY
    day_number