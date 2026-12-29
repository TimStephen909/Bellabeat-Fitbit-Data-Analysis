-- =====================================================
-- Bellabeat Capstone Project
-- File: 32_user_sleep_duration_distribution.sql
-- Stage: Analyze (Sleep Analysis)
-- =====================================================

-- PURPOSE:
-- Analyse the distribution of average sleep duration
-- across individual users.

-- OBJECTIVE:
-- Categorise users based on their average daily
-- recorded sleep duration.

-- QUERY:

WITH user_sleep AS (
    SELECT
        Id,
        COUNT(*) AS recorded_sleep_days,
        AVG(TotalMinutesAsleep) AS avg_minutes_asleep

    FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`
    GROUP BY Id
)

SELECT
    CASE
        WHEN avg_minutes_asleep < 360
          THEN 'Below 6 hours'
        WHEN avg_minutes_asleep < 480
          THEN '6 to 8 hours'
        ELSE '8 hours or more'
    END AS sleep_duration_category,

    COUNT(*) AS total_users,

    ROUND(
          COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2
    ) AS percentage

FROM user_sleep

GROUP BY sleep_duration_category

ORDER BY
    CASE sleep_duration_category
      WHEN 'Below 6 hours' THEN 1
      WHEN '6 to 8 hours' THEN 2
      WHEN '8 hours or more' THEN 3
    END;

-- FINDINGS:
-- Below 6 hours: 8 users (33.33%)
-- 6 to 8 hours: 14 users (58.33%)
-- 8 hours or more: 2 users (8.33%)
-- Total users: 24
--
-- CONCLUSION:
-- Most users (58.33%) averaged between
-- 6 and 8 hours of sleep per recorded day.
--
-- One-third of users averaged below 6 hours,
-- while only two users averaged 8 hours or more.
--
-- This distribution differs from the distribution
-- of individual sleep records because each user
-- contributes only one average to this analysis.
--
-- User averages are based on different numbers
-- of recorded sleep days, which should be considered
-- when interpreting the results.
