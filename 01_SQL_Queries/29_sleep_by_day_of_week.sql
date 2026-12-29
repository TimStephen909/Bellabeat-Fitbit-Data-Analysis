-- =====================================================
-- Bellabeat Capstone Project
-- File: 29_sleep_by_day_of_week.sql
-- Stage: Analyze (Sleep Analysis)
-- =====================================================

-- PURPOSE:
-- Analyse recorded sleep patterns across the
-- different days of the week.

-- OBJECTIVE:
-- Compare average sleep duration, time in bed
-- and estimated sleep efficiency by day.

-- QUERY:

SELECT
  FORMAT_DATE('%A', SleepDate) AS day_of_week,

  EXTRACT(DAYOFWEEK FROM SleepDate) AS day_number,

  COUNT(*) AS total_records,

  ROUND(AVG(TotalMinutesAsleep)/60, 2) AS avg_hours_asleep,

  ROUND(AVG(TotalTimeInBed)/60, 2) AS avg_hours_in_bed,

  ROUND(
        AVG(
            SAFE_DIVIDE(
                TotalMinutesAsleep,
                TotalTimeInBed
              ) * 100
        ), 2
  ) AS avg_sleep_efficiency

FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`

GROUP BY
    day_of_week,
    day_number

ORDER BY day_number;

-- FINDINGS:
-- Highest average sleep duration: Sunday (7.55 hours)
-- Lowest average sleep duration: Thursday (6.69 hours)
-- Highest average sleep efficiency: Thursday (92.27%)
-- Lowest average sleep efficiency: Sunday (90.51%)
-- Total records across all days: 410
--
-- CONCLUSION:
-- Average sleep duration varied across the week.
-- Sunday had the longest average sleep duration,
-- while Thursday had the shortest.
--
-- Sleep efficiency did not follow the same pattern.
-- Thursday had the highest average efficiency,
-- despite having the shortest average sleep duration.
--
-- These are descriptive observations and do not
-- establish that the day of the week causes
-- differences in sleep behaviour.