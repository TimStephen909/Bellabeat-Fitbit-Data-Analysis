-- =====================================================
-- Bellabeat Capstone Project
-- File: 23_activity_intensity_by_day.sql
-- Stage: Analyze (Daily Activity Analysis)
-- =====================================================

-- PURPOSE:
-- Analyse activity intensity patterns across the
-- different days of the week.

-- OBJECTIVE:
-- Compare average very active, fairly active,
-- lightly active and sedentary minutes by day.

-- QUERY:

SELECT
    FORMAT_DATE('%A', ActivityDate) AS day_of_week,

    EXTRACT(DAYOFWEEK FROM ActivityDate) AS day_number,

    ROUND(AVG(VeryActiveMinutes), 2) AS avg_very_active_minutes,

    ROUND(AVG(FairlyActiveMinutes), 2) AS avg_fairly_active_minutes,

    ROUND(AVG(LightlyActiveMinutes), 2) AS avg_lightly_active_minutes,

    ROUND(AVG(SedentaryMinutes),2 ) AS avg_sedentary_minutes

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`

GROUP BY 
      day_of_week,
      day_number

ORDER BY day_number;

-- FINDINGS:
-- Highest very active minutes: Monday (23.11)
-- Lowest very active minutes: Thursday (19.41)
-- Highest fairly active minutes: Saturday (15.20)
-- Lowest fairly active minutes: Thursday (11.96)
-- Highest lightly active minutes: Saturday (207.15)
-- Lowest lightly active minutes: Sunday (173.98)
-- Highest sedentary minutes: Monday (1,027.94)
-- Lowest sedentary minutes: Thursday (961.99)
--
-- CONCLUSION:
-- Average lightly active minutes were substantially
-- higher than very active and fairly active minutes
-- throughout the week.
--
-- Monday recorded the highest average sedentary time,
-- while Thursday recorded the lowest.
--
-- The four activity-minute categories do not account
-- for the entire 1,440 minutes in an average day.
-- Therefore, they should not be interpreted as a
-- complete representation of daily time allocation.