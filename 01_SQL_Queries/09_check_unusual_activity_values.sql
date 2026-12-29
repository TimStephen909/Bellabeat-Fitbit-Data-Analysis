-- =====================================================
-- Bellabeat Capstone Project
-- File: 09_check_unusual_activity_values.sql
-- Stage: Process (Data Quality Checks)
-- =====================================================

-- PURPOSE:
-- Identify unusual values in the daily activity dataset
-- that may require further investigation.

-- OBJECTIVE:
-- Examine zero, negative, and unusually high activity
-- values to identify potential data-quality issues.

-- QUERY 1:
-- Check for zero and negative values and activity
-- durations exceeding the number of minutes in a day.

SELECT
  COUNTIF(TotalSteps = 0) AS zero_step_records,
  COUNTIF(TotalSteps < 0) AS negative_steps,
  COUNTIF(TotalDistance < 0) AS negative_distance,
  COUNTIF(Calories < 0) AS negative_calories,
  COUNTIF (
    VeryActiveMinutes + FairlyActiveMinutes
    + LightlyActiveMinutes + SedentaryMinutes > 1440
  ) AS records_over_1440_minutes
FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`

-- QUERY 2:
-- Investigate records with zero total steps to determine
-- whether they also contain zero distance, calories,
-- and active minutes.

SELECT
  COUNT(*) AS zero_step_records,
  COUNTIF(TotalDistance = 0) AS zero_distance_records,
  COUNTIF(Calories = 0) AS zero_calorie_records,
  COUNTIF (
    VeryActiveMinutes = 0
    AND FairlyActiveMinutes = 0
    AND LightlyActiveMinutes = 0
  ) AS no_active_minutes_records,
  COUNTIF(SedentaryMinutes = 1440) AS full_day_sedentary_records
FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`
WHERE TotalSteps = 0;

-- FINDINGS:
-- 77 records had zero total steps.
-- All 77 records also had zero total distance.
-- 4 records had zero calories.
-- 76 records had zero very active, fairly active,
-- and lightly active minutes.
-- 72 records had 1,440 sedentary minutes, representing
-- a full day.

-- CONCLUSION:
-- The combination of zero steps, zero distance, and zero
-- active minutes suggests that many records may represent
-- non-wear days or incomplete tracking.
-- These records will not be automatically deleted.
-- They will be retained and considered during analysis
-- to avoid removing potentially valid observations.

