-- =====================================================
-- Bellabeat Capstone Project
-- File: 04_verify_cleaned_sleep.sql
-- Stage: Process (Data Cleaning)
-- =====================================================

-- PURPOSE:
-- Verify the results of duplicate removal in the cleaned
-- sleep dataset.

-- OBJECTIVE:
-- Confirm the total number of records and unique users
-- retained after deduplication.

-- QUERY:

SELECT 
  COUNT(*) AS total_rows,
  COUNT(DISTINCT Id) AS unique_users
FROM crypto-isotope-467703-p1.bellabeat.sleep_day_clean

-- FINDINGS:
-- Original sleep dataset: 413 records
-- Cleaned sleep dataset: 410 records
-- Unique users retained: 24
-- Three extra duplicate rows were successfully removed.
-- All 24 unique users were retained.

-- CONCLUSION:
-- The cleaned sleep dataset contains 410 records
-- across 24 unique users, confirming the expected
-- deduplication results.