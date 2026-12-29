-- =====================================================
-- Bellabeat Capstone Project
-- File: 14_standardise_sleep_date.sql
-- Stage: Process (Data Standardisation)
-- =====================================================

-- BACKGROUND:
-- The date-format investigation confirmed that all 410
-- sleep records contained the time component 00:00:00.
-- Therefore, the time component carries no additional
-- information for the intended analysis.

-- PURPOSE:
-- Standardise the sleep date by converting SleepDay
-- from STRING to DATE.

-- OBJECTIVE:
-- Create a final cleaned sleep table with a standardised
-- date column while retaining all original measurements.

-- =====================================================
-- QUERY 1: Create the final cleaned sleep dataset
-- =====================================================

CREATE OR REPLACE TABLE
crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final AS

SELECT
  Id,
  DATE(
      PARSE_DATETIME(
          '%m/%d/%Y %I:%M:%S %p',SleepDay)
  ) AS SleepDate,
  TotalSleepRecords,
  TotalMinutesAsleep,
  TotalTimeInBed

FROM crypto-isotope-467703-p1.bellabeat.sleep_day_clean;

-- =====================================================
-- QUERY 2: Verify the standardised sleep dataset
-- =====================================================

SELECT 
  COUNT(*) AS total_rows,
  COUNT(DISTINCT Id) AS unique_users,
  MIN(SleepDate) AS first_sleep_date,
  MAX(SleepDate) AS last_sleep_date,
  COUNTIF(SleepDate IS NULL) AS missing_sleep_dates

FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`;

-- FINDINGS:
-- Total records: 410
-- Unique users: 24
-- First sleep date: 2016-04-12
-- Last sleep date: 2016-05-12
-- Missing sleep dates: 0

-- CONCLUSION:
-- The SleepDay column was successfully converted
-- from STRING to DATE and renamed SleepDate.
-- All 410 records were retained.
-- No missing dates were introduced during conversion.
-- The final cleaned sleep table is ready for subsequent
-- data-quality checks and analysis.