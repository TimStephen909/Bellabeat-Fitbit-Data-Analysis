-- =====================================================
-- Bellabeat Capstone Project
-- File: 27_sleep_duration_distribution.sql
-- Stage: Analyze (Sleep Analysis)
-- =====================================================

-- PURPOSE:
-- Analyse the distribution of recorded sleep duration.

-- OBJECTIVE:
-- Categorise sleep records into duration groups
-- and calculate the number and percentage of records
-- in each group.

-- QUERY:

SELECT
    CASE
        WHEN TotalMinutesAsleep < 360 THEN 'Below 6 hours'
        WHEN TotalMinutesAsleep < 480 Then '6 to 8 hours'
        ELSE '8 hours or more'
    END AS sleep_duration_category,

    COUNT(*) AS total_records,

    ROUND(
          COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2

    ) AS percentage

FROM  `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`

GROUP BY sleep_duration_category

ORDER BY
    CASE sleep_duration_category
        WHEN 'Below 6 hours' THEN 1
        WHEN '6 to 8 hours' THEN 2
        WHEN '8 hours or more' THEN 3
    END;

-- FINDINGS:
-- Below 6 hours: 100 records (24.39%)
-- 6 to 8 hours: 194 records (47.32%)
-- 8 hours or more: 116 records (28.29%)
--
-- CONCLUSION:
-- The largest category was 6 to 8 hours,
-- representing 47.32% of recorded sleep days.
--
-- Approximately 24.39% of records showed
-- less than 6 hours of recorded sleep.
--
-- Sleep duration varied across the dataset.
-- Results represent recorded sleep days rather
-- than equally weighted individual users.
