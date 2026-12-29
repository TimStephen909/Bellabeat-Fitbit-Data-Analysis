-- =====================================================
-- Bellabeat Capstone Project
-- File: 20_investigate_zero_step_impact.sql
-- Stage: Analyze (Daily Activity Analysis)
-- =====================================================

-- PURPOSE:
-- Investigate the impact of zero-step records on
-- average daily step counts.

-- OBJECTIVE:
-- Compare average daily steps across all records
-- with the average calculated using only records
-- containing more than zero steps.

-- QUERY:

SELECT
    COUNT(*) AS total_records,

    COUNTIF(TotalSteps = 0) AS zero_step_records,

    COUNTIF(TotalSteps > 0) AS positive_step_records,

    ROUND(AVG(TotalSteps), 2) AS avg_steps_all_records,

    ROUND(
          AVG(CASE
              WHEN TotalSteps > 0 THEN TotalSteps
            END), 2
    ) AS avg_steps_positive_records

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`;

-- FINDINGS:
-- Total records: 940
-- Zero-step records: 77 (8.19%)
-- Positive-step records: 863
-- Average steps across all records: 7,637.91
-- Average steps across positive-step records: 8,319.39

-- CONCLUSION:
-- Zero-step records account for 8.19% of the dataset.
-- Excluding these records increases the average daily
-- step count by approximately 681 steps.
-- Zero-step records are retained because their cause
-- cannot be confirmed.
-- Both averages will be considered when interpreting
-- daily activity patterns.