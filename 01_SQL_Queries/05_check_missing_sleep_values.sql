-- =====================================================
-- Bellabeat Capstone Project
-- File: 05_check_missing_sleep_values.sql
-- Stage: Process (Data Cleaning)
-- =====================================================

-- PURPOSE:
-- Check for missing (NULL) values in the cleaned sleep
-- dataset.

-- OBJECTIVE:
-- Determine whether important fields contain missing
-- values that could affect subsequent analysis.

-- QUERY:

SELECT
  COUNT(*) AS total_rows,
  COUNTIF(Id IS NULL) AS missing_id,
  COUNTIF(SleepDay IS NULL) AS missing_sleep_date,
  COUNTIF(TotalSleepRecords IS NULL) AS missing_sleep_records,
  COUNTIF(TotalMinutesAsleep IS NULL) AS missing_minutes_asleep,
  COUNTIF(TotalTimeInBed IS NULL) AS missing_time_in_bed
FROM crypto-isotope-467703-p1.bellabeat.sleep_day_clean

-- FINDINGS:
-- No NULL values were identified in the five columns.
-- All 410 records contain values in the checked fields.

-- CONCLUSION:
-- No missing-value treatment is required for the
-- investigated sleep dataset columns.