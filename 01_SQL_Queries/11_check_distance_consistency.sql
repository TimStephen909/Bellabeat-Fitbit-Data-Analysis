-- =====================================================
-- Bellabeat Capstone Project
-- File: 11_check_distance_consistency.sql
-- Stage: Process (Data Quality Checks)
-- =====================================================

-- PURPOSE:
-- Investigate the consistency of distance measurements
-- in the daily activity dataset.

-- OBJECTIVE:
-- Examine differences between total distance and the
-- individual activity distance categories, as well as
-- between total distance and tracker distance.
-- Identify records with inconsistent distance measurements
-- for further investigation.

-- =====================================================
-- QUERY 1: Identify distance inconsistencies
-- =====================================================

SELECT
  COUNT(*) AS total_records,
  
  COUNTIF (
      ABS(TotalDistance -
          (VeryActiveDistance +
            ModeratelyActiveDistance +
            LightActiveDistance)
          ) > 0.1
  ) AS distance_mismatch_records,
  
  COUNTIF(
      TotalDistance = 0
      AND TotalSteps > 0
  ) AS zero_distance_with_steps_records

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`

-- =====================================================
-- QUERY 2: Investigate activity distance inconsistencies
-- =====================================================
-- PURPOSE:
-- Examine individual records where total distance
-- differs from the combined activity distance categories.

SELECT
  Id,
  ActivityDate,
  TotalSteps,
  TotalDistance,
  VeryActiveDistance,
  ModeratelyActiveDistance,
  LightActiveDistance,

  ROUND(
      TotalDistance -
      (VeryActiveDistance +
        ModeratelyActiveDistance +
        LightActiveDistance), 3
  ) AS distance_difference

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`

WHERE ABS(
      TotalDistance -
      (VeryActiveDistance + 
       ModeratelyActiveDistance +
       LightActiveDistance)
) > 0.1

ORDER BY ABS(
        TotalDistance - 
        (VeryActiveDistance +
         ModeratelyActiveDistance +
         LightActiveDistance)
) DESC;

-- =====================================================
-- QUERY 3: Identify zero-distance records with steps
-- =====================================================

-- PURPOSE:
-- Retrieve records where users recorded steps despite
-- having zero total distance.

SELECT *

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`

WHERE TotalDistance = 0
  AND TotalSteps > 0;

-- =====================================================
-- QUERY 4: Compare TotalDistance and TrackerDistance
-- =====================================================

-- PURPOSE:
-- Examine consistency between total distance and
-- tracker distance measurements.

SELECT 
  COUNT(*) AS total_records,

  COUNTIF(
      ABS(totalDistance - TrackerDistance) > 0.1
  ) AS distance_difference_records,

  COUNTIF(
        TotalDistance = TrackerDistance
  ) AS matching_distance_records,

  ROUND(
      MAX(ABS(TotalDistance - TrackerDistance)), 3
  ) AS maximum_distance_difference

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`


-- =====================================================
-- QUERY 5: Investigate TotalDistance differences
-- =====================================================

-- PURPOSE:
-- Inspect individual records where total distance and
-- tracker distance differ by more than 0.1 km.

SELECT
  Id,
  ActivityDate,
  TotalSteps,
  TotalDistance,
  TrackerDistance,
  LoggedActivitiesDistance,

  ROUND(
      TotalDistance - TrackerDistance, 3
  ) AS distance_difference,

  Calories

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`
WHERE ABS(TotalDistance - TrackerDistance) > 0.1
ORDER BY ABS(TotalDistance - TrackerDistance) DESC;

-- FINDINGS:
-- A total of 940 daily activity records were examined.
-- 925 records had matching TotalDistance and TrackerDistance.
-- 14 records had differences greater than 0.1 km.
-- The maximum difference was 1.83 km.
-- 12 of the 14 flagged records belonged to participant
-- 7007744171.
-- The remaining 2 records belonged to participant
-- 6962181067.
-- The flagged records contained substantial step counts
-- and positive calorie values.

-- CONCLUSION:
-- Most records showed agreement between TotalDistance
-- and TrackerDistance.
-- However, a small number of records showed discrepancies,
-- particularly for participant 7007744171.
-- The original distance measurements will be retained.
-- No values will be replaced or deleted because there is
-- insufficient evidence to establish which measurement
-- is more accurate.
-- These discrepancies will be considered when interpreting
-- distance-related analysis results.