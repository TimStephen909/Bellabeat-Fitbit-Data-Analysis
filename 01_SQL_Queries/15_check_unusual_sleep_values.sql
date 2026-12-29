-- =====================================================
-- Bellabeat Capstone Project
-- File: 15_check_unusual_sleep_values.sql
-- Stage: Process (Data Quality Checks)
-- =====================================================

-- PURPOSE:
-- Identify unusual or potentially invalid values
-- in the cleaned sleep dataset.

-- OBJECTIVE:
-- Check for zero or negative sleep measurements,
-- as well as records where sleep duration exceeds
-- the recorded time in bed.

-- QUERY:

SELECT 
  COUNT(*) AS total_records,
  COUNTIF(TotalSleepRecords = 0) 
	AS zero_sleep_records,
  COUNTIF(TotalMinutesAsleep < 0) 
	AS negative_sleep_records,
  COUNTIF(TotalMinutesAsleep = 0) 
	AS zero_sleep_duration_records,
  COUNTIF(TotalMinutesAsleep < 0) 
	AS negative_sleep_duration_records,
  COUNTIF(TotalTimeInBed = 0) 
	AS zero_time_in_bed_records,
  COUNTIF(TotalTimeInBed < 0) 
	AS negative_time_in_bed_records,
  COUNTIF(TotalMinutesAsleep > TotalTimeInBed) 
	AS sleep_exceeding_time_in_bed_records

FROM crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final;

-- FINDINGS:
-- No unusual values were detected across the 410 records
-- for the conditions tested.

-- CONCLUSION:
-- The investigated sleep measurements did not show
-- any unusual values based on the specified conditions.
-- No additional treatment is required for these checks.
