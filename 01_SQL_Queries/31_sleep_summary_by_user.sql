-- =====================================================
-- Bellabeat Capstone Project
-- File: 31_sleep_summary_by_user.sql
-- Stage: Analyze (Sleep Analysis)
-- =====================================================

-- PURPOSE:
-- Analyse recorded sleep behaviour at the individual
-- user level.

-- OBJECTIVE:
-- Calculate each user's average sleep duration,
-- time in bed and estimated sleep efficiency.

-- QUERY:

SELECT

    COUNT(*) AS recorded_sleep_days,

    ROUND(AVG(
            TotalMinutesAsleep)/ 60, 2) AS avg_hours_asleep,

    ROUND(AVG(
            TotalTimeInBed)/60, 2) AS avg_hours_in_bed,
    
    ROUND(
          AVG(
              SAFE_DIVIDE(
                  TotalMinutesAsleep,
                  TotalTimeInBed
              ) * 100
          ), 2
    ) AS avg_sleep_efficiency

FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`
GROUP BY Id
ORDER BY avg_hours_asleep DESC;

-- FINDINGS:
-- Total users with sleep records: 24
-- Highest average sleep duration:
-- 10.87 hours (3 recorded days)
--
-- Highest average among users with at least
-- 20 recorded days: 8.44 hours
--
-- Lowest average sleep duration:
-- 1.02 hours (1 recorded day)
--
-- Highest average sleep efficiency:
-- 98.49% (3 recorded days)
--
-- Lowest average sleep efficiency:
-- 63.37% (28 recorded days)
--
-- CONCLUSION:
-- Sleep behaviour varied considerably between users.
--
-- Some users recorded consistently longer average
-- sleep durations, while others recorded considerably
-- shorter durations.
--
-- Differences in recording coverage must be considered
-- when comparing individual user averages.
--
-- Users with very few recorded sleep days should
-- not be treated as representative of their usual
-- sleep behaviour.
