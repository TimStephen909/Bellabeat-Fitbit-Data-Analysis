-- =====================================================
-- Bellabeat Capstone Project
-- File: 18_create_combined_dataset.sql
-- Stage: Process (Dataset Integration)
-- =====================================================

-- PURPOSE:
-- Combine daily activity and sleep data into a single
-- analysis-ready dataset.

-- OBJECTIVE:
-- Create a dataset containing matching activity and
-- sleep records based on user ID and calendar date.

-- =====================================================
-- QUERY 1:Create the combined activity and sleep dataset
-- =====================================================

CREATE OR REPLACE TABLE
`crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis` AS

SELECT
    a.Id,
    a.ActivityDate,

    -- Daily acitivity measurements
    a.TotalSteps,
    a.TotalDistance,
    a.VeryActiveMinutes,
    a.FairlyActiveMinutes,
    a.LightlyActiveMinutes,
    a.SedentaryMinutes,
    a.Calories,

    -- Sleep measurements
    s.TotalSleepRecords,
    s.TotalMinutesAsleep,
    s.TotalTimeInBed

FROM crypto-isotope-467703-p1.bellabeat.daily_activity_clean a
INNER JOIN crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final s
    ON CAST(a.Id AS String) = s.Id
    AND a.ActivityDate = s.SleepDate;

-- =====================================================
-- QUERY 2: Verify the combined dataset
-- =====================================================

-- PURPOSE:
-- Verify the structure and data quality of the
-- combined activity and sleep dataset.

-- OBJECTIVE:
-- Check the total records, unique users, date coverage,
-- missing values, and duplicate user-date combinations.

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Id) AS unique_users,
    MIN(ActivityDate) AS first_activity_date,
    MAX(ActivityDate) AS last_activity_date,

    COUNTIF(Id IS NULL) AS missing_user_ids,
    COUNTIF(ActivityDate IS NULL) AS missing_dates,

    COUNT(*) - COUNT(
        DISTINCT CONCAT(
          CAST(Id AS STRING),
          '_',
          CAST(ActivityDate AS STRING)
        )
    ) AS duplicate_user_date_records

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- FINDINGS:
-- Total rows: 410
-- Unique users: 24
-- Date range: 2016-04-12 to 2016-05-12
-- Missing user IDs: 0
-- Missing dates: 0
-- Duplicate user-date records: 0

-- CONCLUSION:
-- The combined dataset was successfully created
-- and verified.
-- Each row represents a matched activity and sleep
-- record for one user on one date.
-- No missing user IDs, missing dates, or duplicate
-- user-date combinations were detected.