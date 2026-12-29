-- =====================================================
-- Bellabeat Capstone Project
-- File: 06_validate_daily_activity.sql
-- Stage: Process (Data Quality Checks)
-- =====================================================

-- PURPOSE:
-- Perform initial validation of the daily activity
-- dataset.

-- OBJECTIVE:
-- Determine the total number of records, unique users,
-- and date range covered by the dataset.

-- QUERY:

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT Id) AS unique_users,
  MIN(ActivityDate) AS first_activity_date,
  MAX(ActivityDate) AS last_activity_date
FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`
