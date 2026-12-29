-- =====================================================
-- Bellabeat Capstone Project
-- File: 30_weekday_vs_weekend_sleep.sql
-- Stage: Analyze (Sleep Analysis)
-- =====================================================

-- PURPOSE:
-- Compare recorded sleep patterns between weekdays
-- and weekends.

-- OBJECTIVE:
-- Calculate average sleep duration, time in bed
-- and estimated sleep efficiency for weekdays
-- and weekends.

-- QUERY:

SELECT
    CASE
      WHEN EXTRACT(DAYOFWEEK FROM SleepDate) IN (1,7)
          THEN 'Weekend'
      ELSE 'Weekday'
    END AS day_type,

    COUNT(*) AS total_records,

    ROUND(AVG(TotalMinutesAsleep)/ 60, 2) AS avg_hours_asleep,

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

GROUP BY day_type

ORDER BY
    CASE day_type
      WHEN 'Weekday' THEN 1
      WHEN 'Weekend' THEN 2
    END;

-- FINDINGS:
-- Weekday:
-- Average sleep duration: 6.88 hours
-- Average time in bed: 7.50 hours
-- Average sleep efficiency: 91.89%
-- Total records: 298
--
-- Weekend:
-- Average sleep duration: 7.26 hours
-- Average time in bed: 8.02 hours
-- Average sleep efficiency: 91.01%
-- Total records: 112
--
-- CONCLUSION:
-- Users recorded approximately 23 minutes more sleep
-- on weekends compared with weekdays.
--
-- Weekend time in bed was also approximately
-- 31 minutes longer.
--
-- Weekday sleep efficiency was slightly higher
-- than weekend sleep efficiency.
--
-- Sleep duration showed a clearer difference between
-- weekdays and weekends than the daily activity
-- measurements examined in this analysis.
--
-- These findings are descriptive and do not establish
-- that the day type causes differences in sleep behaviour.
