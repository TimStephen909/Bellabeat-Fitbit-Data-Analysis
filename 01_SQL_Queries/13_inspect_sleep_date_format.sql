-- =====================================================
-- Bellabeat Capstone Project
-- File: 13_inspect_sleep_date_format.sql
-- Stage: Process (Data Standardisation)
-- =====================================================

-- PURPOSE:
-- Inspect the time component of the SleepDay column
-- in the cleaned sleep dataset.

-- OBJECTIVE:
-- Determine whether the time component is consistent
-- before converting the column to the DATE data type.

-- QUERY:

SELECT 
  TIME(
      PARSE_DATETIME(
          '%m/%d/%Y %I:%M:%S %p',
          SleepDay
      )
  ) AS sleep_time,
  COUNT(*) AS record_count

FROM crypto-isotope-467703-p1.bellabeat.sleep_day_clean
GROUP BY sleep_time
ORDER BY record_count DESC;