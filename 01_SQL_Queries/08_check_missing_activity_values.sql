-- =====================================================
-- Bellabeat Capstone Project
-- File: 08_check_missing_activity_values.sql
-- Stage: Process (Data Quality Checks)
-- =====================================================

-- PURPOSE:
-- Check for missing (NULL) values in the daily activity
-- dataset.

-- OBJECTIVE:
-- Determine whether any of the 15 dataset columns contain
-- missing values that could affect subsequent analysis.

-- QUERY:

SELECT
  COUNT(*) AS total_rows,
  COUNTIF (Id IS NULL) 
	AS missing_id,
  COUNTIF(ActivityDate IS NULL) 
	AS missing_activity_date,
  COUNTIF(TotalSteps IS NULL) 
	AS missing_total_steps,
  COUNTIF(TotalDistance IS NULL) 
	AS missing_total_distance,
  COUNTIF(TrackerDistance IS NULL) 
	AS missing_tracker_distance,
  COUNTIF(LoggedActivitiesDistance IS NULL) 
	AS missing_logged_distance,
  COUNTIF(VeryActiveDistance IS NULL) 
	AS missing_very_active_distance,
  COUNTIF(ModeratelyActiveDistance IS NULL) 
	AS missing_moderately_active_distance,
  COUNTIF(LightActiveDistance IS NULL) 
	AS missing_light_active_distance,
  COUNTIF(SedentaryActiveDistance IS NULL) 
	AS missing_sedentary_active_distance,
  COUNTIF(VeryActiveMinutes IS NULL) 
	AS missing_very_active_minutes,
  COUNTIF(FairlyActiveMinutes IS NULL) 
	AS missing_fairly_active_minutes,
  COUNTIF(LightlyActiveMinutes IS NULL) 
	AS missing_lightly_active_minutes,
  COUNTIF(SedentaryMinutes IS NULL) 
	AS missing_sedentary_minutes,
  COUNTIF(Calories IS NULL) 
	AS missing_calories

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`

-- FINDINGS:
-- Total records checked: 940
-- Missing Id: 0
-- Missing ActivityDate: 0
-- Missing TotalSteps: 0
-- Missing TotalDistance: 0
-- Missing TrackerDistance: 0
-- Missing LoggedActivitiesDistance: 0
-- Missing VeryActiveDistance: 0
-- Missing ModeratelyActiveDistance: 0
-- Missing LightActiveDistance: 0
-- Missing SedentaryActiveDistance: 0
-- Missing VeryActiveMinutes: 0
-- Missing FairlyActiveMinutes: 0
-- Missing LightlyActiveMinutes: 0
-- Missing SedentaryMinutes: 0
-- Missing Calories: 0

-- CONCLUSION:
-- No missing values were identified in the checked fields.
-- No missing-value treatment is required based on the
-- results of this check.