-- =====================================================
-- Bellabeat Capstone Project
-- File: 02_investigate_sleep_duplicates.sql
-- Stage: Process (Data Cleaning)
-- =====================================================

-- PURPOSE:
-- Investigate duplicate sleep records identified during
-- the initial data-quality check.

-- BACKGROUND:
-- The duplicate check identified three user-date
-- combinations containing two records each.

-- OBJECTIVE:
-- Determine whether the identified records are exact
-- duplicates or contain different sleep measurements.

-- QUERY:

SELECT
  Id,
  SleepDay,
  TotalSleepRecords,
  TotalMinutesAsleep,
  TotalTimeInBed
FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_raw`
WHERE 
  (Id = '4388161847'AND DATE(PARSE_DATETIME('%m/%d/%Y %I:%M:%S %p', SleepDay)) = '2016-05-05')
  OR
  (Id = '4702921684' AND DATE(PARSE_DATETIME('%m/%d/%Y %I:%M:%S %p', SleepDay)) = '2016-05-07')
  OR
  (Id = '8378563200' AND DATE(PARSE_DATETIME('%m/%d/%Y %I:%M:%S %p', SleepDay)) = '2016-04-25')
ORDER BY
  Id,
  SleepDay;

-- FINDINGS:
-- Three user-date combinations were investigated.
-- All six rows contained identical values across all
-- five columns.
-- Three extra duplicate rows were identified.

-- CONCLUSION:
-- The identified records are exact duplicates.
-- One copy of each record will be retained when creating
-- the cleaned sleep dataset.