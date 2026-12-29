-- =====================================================
-- Bellabeat Capstone Project
-- File: 10_check_high_activity_values.sql
-- Stage: Process (Data Quality Checks)
-- =====================================================

-- PURPOSE:
-- Identify the maximum recorded values across daily
-- activity measurements.

-- Query 1:
-- Examine the highest recorded values to identify
-- potentially unusual activity measurements.

SELECT
    MAX(TotalSteps) AS maximum_steps,
    MAX(TotalDistance) AS maximum_distance,
    MAX(Calories) AS maximum_calories,
    MAX(VeryActiveMinutes) AS maximum_very_active_minutes,
    MAX(FairlyActiveMinutes) AS maximum_fairly_active_minutes,
    MAX(LightlyActiveMinutes) AS maximum_lightly_active_minutes,
    MAX(SedentaryMinutes) AS maximum_sedentary_minutes
FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`

-- Query 2:
-- Examine whether unusually high step counts are
-- supported by other activity measurements.

SELECT
    Id,
    ActivityDate,
    TotalSteps,
    TotalDistance,
    Calories,
    VeryActiveMinutes,
    FairlyActiveMinutes,
    LightlyActiveMinutes,
    SedentaryMinutes
FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_raw`
ORDER BY TotalSteps DESC
LIMIT 10;

-- FINDINGS:
-- The maximum daily step count was 36,019 steps.
-- The maximum daily distance was approximately 28.03 km.
-- The 10 highest-step records showed positive distances,
-- calorie values, and active minutes.
-- Several participants appeared multiple times among
-- the 10 highest-step records.
-- High step counts generally corresponded with high
-- recorded distances and active minutes.

-- CONCLUSION:
-- The inspected high-activity records appear plausible
-- based on their associated activity measurements.
-- No obvious data-entry errors were identified.
-- These records will be retained in the dataset.
-- Further statistical analysis may be conducted during
-- the analysis stage to identify potential outliers.