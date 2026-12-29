-- =====================================================
-- Bellabeat Capstone Project
-- File: 07_check_daily_activity_duplicates.sql
-- Stage: Process (Data Quality Checks)
-- =====================================================

-- PURPOSE:
-- Identify potential duplicate records in the daily
-- activity dataset.

-- OBJECTIVE:
-- Determine whether any user has more than one activity
-- record for the same date.

-- QUERY:

SELECT
  Id,
  ActivityDate,
  COUNT(*) AS record_count
FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`
GROUP BY
  Id,
  ActivityDate
HAVING COUNT(*) > 1
ORDER BY
  record_count DESC;

-- FINDINGS:
-- No duplicate combinations of user ID and activity
-- date were identified.

-- CONCLUSION:
-- All daily activity records have unique combinations
-- of user ID and activity date.
-- No duplicate removal is required based on this check.