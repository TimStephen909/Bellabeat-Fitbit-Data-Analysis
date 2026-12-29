-- =====================================================
-- Bellabeat Capstone Project
-- File: 28_sleep_efficiency_analysis.sql
-- Stage: Analyze (Sleep Analysis)
-- =====================================================

-- PURPOSE:
-- Analyse estimated sleep efficiency across
-- the recorded sleep data.

-- OBJECTIVE:
-- Calculate the percentage of time spent in bed
-- that was recorded as actual sleep.

-- QUERY:

SELECT
    COUNT(*) AS total_records,

    ROUND(
        AVG(
            SAFE_DIVIDE(
                TotalMinutesAsleep,
                TotalTimeInBed
            ) * 100
        ), 2
    ) AS avg_sleep_efficiency,

    ROUND(
        MIN(
            SAFE_DIVIDE(
                TotalMinutesAsleep,
                TotalTimeInBed
            ) * 100
        ), 2
    ) AS min_sleep_efficiency,

    ROUND(
        MAX(
             SAFE_DIVIDE(
                TotalMinutesAsleep,
                TotalTimeInBed
            ) * 100
        ), 2
    ) AS max_sleep_efficiency

FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`;         

-- FINDINGS:
-- Total records: 410
-- Average sleep efficiency: 91.65%
-- Minimum sleep efficiency: 49.84%
-- Maximum sleep efficiency: 100%
--
-- CONCLUSION:
-- Average estimated sleep efficiency was 91.65%.
--
-- This indicates that, on average, a large proportion
-- of recorded time in bed was also recorded as sleep.
--
-- However, efficiency varied across records,
-- with the lowest recorded value at 49.84%.
--
-- This is a dataset-derived estimate and should not
-- be interpreted as a clinical sleep assessment.