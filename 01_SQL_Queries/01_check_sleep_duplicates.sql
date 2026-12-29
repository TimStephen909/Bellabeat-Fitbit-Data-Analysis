-- =====================================================
-- Bellabeat Capstone Project
-- File: 01_check_sleep_duplicates.sql
-- Stage: Process (Data Cleaning)
-- =====================================================

-- PURPOSE:
-- Identify potential duplicate records in the raw sleep
-- dataset based on user ID and sleep date.

-- OBJECTIVE:
-- Determine whether multiple sleep records exist for
-- the same user on the same date.

-- QUERY:

SELECT
    Id,
    DATE(PARSE_DATETIME('%m/%d/%Y %I:%M:%S %p', SleepDay)) AS sleep_date,
    COUNT(*) AS record_count
FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_raw`
GROUP BY
    Id,
    sleep_date
HAVING COUNT(*) > 1
ORDER BY
    record_count DESC;

-- FINDINGS:
-- Three user-date combinations were identified with
-- duplicate records.
-- Each combination contained two records.

-- CONCLUSION:
-- Further investigation is required to determine whether
-- the identified records are exact duplicates or contain
-- different sleep measurements.