-- =====================================================
-- Bellabeat Capstone Project
-- File: 17_check_user_date_coverage.sql
-- Stage: Process (Dataset Comparison)
-- =====================================================

-- =====================================================
-- QUERY 1: Compare recorded dates by user
-- =====================================================

-- PURPOSE:
-- Compare the number of recorded dates for each user
-- in the daily activity and sleep datasets.

-- OBJECTIVE:
-- Identify differences in individual users' date
-- coverage across both datasets.

WITH activity_dates AS (
    SELECT
      Id,
      COUNT(DISTINCT ActivityDate) AS activity_days
    FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`
    GROUP BY Id
),

sleep_dates AS (
    SELECT
      Id,
      COUNT(DISTINCT SleepDate) AS sleep_days
    FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`
    GROUP BY Id
)

SELECT
  a.Id,
  a.activity_days,
  s.sleep_days
FROM activity_dates a
INNER JOIN sleep_dates s
  ON CAST(a.Id AS STRING) = s.Id
ORDER BY a.Id;

-- FINDINGS:
-- A total of 24 users appear in both datasets.
-- Activity records per user range from 18 to 31 days.
-- Sleep records per user range from 1 to 31 days.
-- Sleep recording frequency varies considerably
-- between users.
-- Some users have extensive activity records but
-- very limited sleep records.

-- CONCLUSION:
-- The number of recorded sleep days varies considerably
-- between users.
-- Further investigation is required to determine whether
-- activity and sleep records correspond to the same dates.
-- Users with incomplete sleep records should not
-- automatically be treated as having zero sleep.

-- =====================================================
-- QUERY 2: Compare actual recorded dates
-- =====================================================

-- PURPOSE:
-- Compare the actual recorded dates between the daily
-- activity and sleep datasets.

-- OBJECTIVE:
-- Identify matching and non-matching dates for each user.

WITH activity_dates AS (
      SELECT
        CAST(Id AS STRING) AS user_id,
        ActivityDate
      FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`
),

sleep_dates AS (
      SELECT 
        Id AS user_id,
        SleepDate
      FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`
),

date_comparison AS (
      SELECT
        COALESCE(a.user_id, s.user_id) AS user_id,
        a.ActivityDate,
        s.SleepDate
      FROM activity_dates a
      FULL OUTER JOIN sleep_dates s
        ON a.user_id = s.user_id
        AND a.ActivityDate = s.SleepDate
)

SELECT
  user_id,
  
  COUNTIF(ActivityDate IS NOT NULL) AS activity_days,
  
  COUNTIF(SleepDate IS NOT NULL) AS sleep_days,
  
  COUNTIF(
      ActivityDate IS NOT NULL
      AND SleepDate IS NULL
  ) AS activity_only_days,

  COUNTIF(
      ActivityDate IS NULL
      AND SleepDate IS NOT NULL
  ) AS sleep_only_days

FROM date_comparison
GROUP BY user_id
ORDER BY user_id;

-- FINDINGS:
-- The comparison returned 33 users.
-- All 24 users with sleep records also have
-- corresponding daily activity records.
-- Nine users have no sleep records.
-- Activity-only days vary considerably between users.
-- No sleep-only days were identified.
-- Three users have matching records across all
-- 31 calendar dates.

-- CONCLUSION:
-- All recorded sleep dates have corresponding daily
-- activity records for the same user and date.
-- Therefore, the datasets can be matched using both
-- user ID and calendar date.
-- However, sleep data coverage is incomplete for
-- some users. 
-- Missing sleep records must not be interpreted as 
-- zero sleep.
-- All original activity records should be retained
-- for activity-related analysis, while sleep-related
-- Analysis should use only available sleep records.

-- =====================================================
-- QUERY 3: Calculate overall user-date coverage
-- =====================================================

-- PURPOSE:
-- Calculate the overall matching coverage between
-- daily activity and sleep records.

-- OBJECTIVE:
-- Quantify the number of matching and non-matching
-- user-date records across both datasets.

WITH activity_dates AS (
    SELECT
        CAST(Id AS STRING) AS user_id,
        ActivityDate
    FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`
  
),

sleep_dates AS (
    SELECT
        Id AS user_id,
        SleepDate
    FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`
  
),

date_comparison AS (
    SELECT
        a.user_id AS activity_user_id,
        s.user_id AS sleep_user_id,
        a.ActivityDate,
        s.SleepDate
    FROM activity_dates a
    FULL OUTER JOIN sleep_dates s
        ON a.user_id = s.user_id
        AND a.ActivityDate = s.SleepDate
)

SELECT
    COUNTIF(ActivityDate IS NOT NULL) AS total_activity_days,
    
    COUNTIF(SleepDate IS NOT NULL) AS total_sleep_days,

    COUNTIF(
        ActivityDate IS NOT NULL
        AND SleepDate IS NOT NULL
    ) AS matching_user_days,

    COUNTIF(
        ActivityDate IS NOT NULL
        AND SleepDate IS NULL
    ) AS activity_only_user_days,

    COUNTIF(
        ActivityDate IS NULL
        AND SleepDate IS NOT NULL
    ) AS sleep_only_user_days

FROM date_comparison;

-- FINDINGS:
-- Total daily activity user-days: 940.
-- Total sleep user-days: 410.
-- Matching user-days: 410.
-- Activity-only user-days: 530.
-- Sleep-only user-days: 0.
-- All 410 sleep records have corresponding daily
-- activity records for the same user and date.
-- Approximately 43.62% of daily activity user-days
-- have matching sleep records.

-- CONCLUSION:
-- All 410 sleep records can be matched with daily
-- activity records using user ID and calendar date.
-- However, 530 activity records have no corresponding
-- sleep records.
-- For combined activity and sleep analysis, only
-- the 410 matching user-days should be used.
-- The original cleaned datasets will be retained
-- for analyses that require only one dataset.