-- =====================================================
-- Bellabeat Capstone Project
-- File: 24_activity_summary_by_user.sql
-- Stage: Analyze (Daily Activity Analysis)
-- =====================================================

-- PURPOSE:
-- Analyse daily activity patterns at the individual
-- user level.

-- OBJECTIVE:
-- Calculate each user's average daily activity
-- measurements and number of recorded days.

-- QUERY:

SELECT
    Id,
    COUNT(*) AS recorded_days,

    ROUND(AVG(TotalSteps), 2) AS avg_daily_steps,

    ROUND(AVG(TotalDistance), 2) AS avg_daily_distance,

    ROUND(AVG(Calories), 2) AS avg_daily_calories,

    ROUND(AVG(VeryActiveMinutes), 2) AS avg_very_active_minutes,

    ROUND(AVG(SedentaryMinutes), 2) AS avg_sedentary_minutes

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`

GROUP BY Id
ORDER BY avg_daily_steps DESC;

-- FINDINGS:
-- Total users: 33
-- Highest average daily steps: 16,040.03
-- Lowest average daily steps: 916.13
-- User with highest average steps: 8877689391
-- User with lowest average steps: 1927972279
--
-- CONCLUSION:
-- Average daily activity levels varied substantially
-- between individual users.
--
-- Some users recorded considerably higher average
-- daily step counts than others.
--
-- Users with fewer recorded days should be interpreted
-- cautiously because their averages are based on
-- fewer observations.
--
-- High average step counts do not necessarily indicate
-- lower sedentary time or higher activity intensity.
