-- =====================================================
-- Bellabeat Capstone Project
-- File: 16_check_dataset_overlap.sql
-- Stage: Process (Dataset Comparison)
-- =====================================================

-- =====================================================
-- QUERY 1: Identify shared users
-- =====================================================

-- PURPOSE:
-- Identify users who appear in both the daily activity
-- and sleep datasets.

-- OBJECTIVE:
-- Determine the number of users shared between
-- the two datasets.

WITH daily_users AS (
    SELECT DISTINCT Id
    FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`
),

sleep_users AS (
    SELECT DISTINCT Id
    FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`
)

SELECT
    COUNT(*) AS total_shared_users
FROM daily_users d
INNER JOIN sleep_users s
    ON CAST(d.Id AS STRING) = s.Id;

-- =====================================================
-- QUERY 2: Identify activity users without sleep records
-- =====================================================

-- PURPOSE:
-- Identify users who appear in the daily activity
-- dataset but not in the sleep dataset.

-- OBJECTIVE:
-- Determine which users have no corresponding
-- sleep records.

SELECT DISTINCT
  d.Id AS activity_user_id

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean` d

LEFT JOIN `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final` s
  ON CAST(d.Id AS STRING) = s.Id

WHERE s.Id IS NULL
ORDER BY activity_user_id;

-- FINDINGS:
-- The daily activity dataset contains 33 unique users.
-- The sleep dataset contains 24 unique users.
-- All 24 sleep users are also present in the daily
-- activity dataset.
-- Nine users appear in the daily activity dataset
-- but have no corresponding sleep records.

-- CONCLUSION:
-- The sleep dataset covers only a subset of users
-- from the daily activity dataset.
-- The nine users without sleep records will be excluded
-- from analyses requiring both activity and sleep data.
-- Their daily activity records will remain available
-- for activity-only analysis.
-- No records will be deleted at this stage.

-- =====================================================
-- QUERY 3: Compare overall date coverage
-- =====================================================

-- PURPOSE:
-- Compare the date coverage of the daily activity
-- and sleep datasets.

-- OBJECTIVE:
-- Identify the date ranges and number of distinct
-- recorded dates in each dataset.

SELECT
  'Daily Activity' AS dataset_name,
  COUNT(DISTINCT ActivityDate) AS recorded_dates,
  MIN(ActivityDate) AS first_date,
  MAX(ActivityDate) AS last_date
FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`

UNION ALL

SELECT
  'Sleep' AS dataset_name,
  COUNT(DISTINCT SleepDate) AS recorded_dates,
  MIN(SleepDate) AS first_date,
  MAX(SleepDate) AS last_date
FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`;

-- FINDINGS:
-- The daily activity dataset contains 31 distinct dates.
-- The sleep dataset contains 31 distinct dates.
-- Both datasets cover the period from 2016-04-12
-- to 2016-05-12.

-- CONCLUSION:
-- Both datasets cover the same overall reporting period.
-- However, identical date ranges do not guarantee that
-- individual users have records on matching dates.
-- Further investigation of user-level date coverage
-- is required before combining the datasets.