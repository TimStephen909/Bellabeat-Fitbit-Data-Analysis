-- =====================================================
-- Bellabeat Capstone Project
-- File: 26_sleep_summary.sql
-- Stage: Analyze (Sleep Analysis)
-- =====================================================

-- PURPOSE:
-- Summarise recorded sleep measurements among Fitbit users.

-- OBJECTIVE:
-- Calculate the average, minimum and maximum values
-- for sleep duration, time in bed and sleep records.

-- QUERY:

SELECT
    COUNT(*) AS total_sleep_records,
    COUNT(DISTINCT Id) AS unique_users,
    MIN(SleepDate) AS first_sleep_date,
    MAX(SleepDate) AS last_sleep_date,

    ROUND(AVG(TotalSleepRecords), 2) AS avg_sleep_records,
    MIN(TotalSleepRecords) AS min_sleep_records,
    MAX(TotalSleepRecords) AS max_sleep_records,

    ROUND(AVG(TotalMinutesAsleep), 2) AS avg_minutes_asleep,
    ROUND(AVG(TotalMinutesAsleep)/ 60, 2) AS avg_hours_asleep,
    MIN(TotalMinutesAsleep) AS min_minutes_asleep,
    MAX(TotalMinutesAsleep) AS max_minutes_asleep,

    ROUND(AVG(TotalTimeInBed), 2) AS avg_minutes_in_bed,
    ROUND(AVG(TotalTimeInBed)/60, 2) AS avg_hours_in_bed,
    MIN(TotalTimeInBed) AS min_minutes_in_bed,
    MAX(TotalTimeInBed) AS max_minutes_in_bed

FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`;


-- FINDINGS:
-- Total sleep records: 410
-- Unique users: 24
-- Average sleep duration: 419.17 minutes (6.99 hours)
-- Average time in bed: 458.48 minutes (7.64 hours)
-- Average difference between time in bed and sleep duration: 39.31 minutes
-- Average sleep sessions: 1.12 per recorded day
-- Minimum sleep duration: 58 minutes
-- Maximum sleep duration: 796 minutes
--
-- CONCLUSION:
-- Users recorded an average of approximately 7 hours
-- of sleep per recorded sleep day.
--
-- Average time in bed exceeded average sleep duration
-- by approximately 39 minutes.
--
-- Sleep duration varied considerably between records.
-- Extreme values should be investigated before drawing
-- conclusions about unusual sleep behaviour.
