-- =====================================================
-- Bellabeat Capstone Project
-- File: 33_activity_sleep_relationship.sql
-- Stage: Analyze (Activity and Sleep Relationship)
-- =====================================================

-- PURPOSE:
-- Explore the relationships between daily activity
-- measurements and recorded sleep behaviour.

-- OBJECTIVE:
-- Analyse activity and sleep metrics using matched
-- user-day records and investigate their correlations.

-- =====================================================
-- QUERY 1: SUMMARY OF THE COMBINED DATASET
-- =====================================================

-- OBJECTIVE:
-- Summarise activity and sleep measurements using
-- matched user-day records.

SELECT
    COUNT(*) AS total_matched_records,
    COUNT(DISTINCT Id) AS unique_users,

    ROUND(AVG(TotalSteps), 2) 
      AS avg_daily_steps,

    ROUND(AVG(VeryActiveMinutes), 2)
      AS avg_very_active_minutes,

    ROUND(AVG(LightlyActiveMinutes), 2)
      AS avg_lightly_active_minutes,

    ROUND(AVG(SedentaryMinutes), 2)
      AS avg_sedentary_minutes,

    ROUND(AVG(TotalMinutesAsleep)/60, 2)
      AS avg_hours_asleep,

    ROUND(AVG(TotalTimeInBed)/60, 2)
      AS avg_hours_in_bed,

    ROUND(
          AVG(
              SAFE_DIVIDE(
                  TotalMinutesAsleep,
                  TotalTimeInBed
              ) * 100
          ), 2
    ) AS avg_sleep_efficiency

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- RESULTS:
-- Matched records: 410
-- Unique users: 24
-- Average daily steps: 8,514.91
-- Average very active minutes: 25.05
-- Average lightly active minutes: 216.54
-- Average sedentary minutes: 712.10
-- Average sleep duration: 6.99 hours
-- Average time in bed: 7.64 hours
-- Average sleep efficiency: 91.65%
--
-- CONCLUSION:
-- The combined dataset contains 410 matched
-- activity and sleep records from 24 users.
--
-- Activity averages differ from the full
-- daily activity dataset.
--
-- Therefore, findings from the combined dataset
-- should be interpreted as applying to users
-- and days with matched sleep records.

-- =====================================================
-- QUERY 2: CORRELATION BETWEEN DAILY STEPS
-- AND SLEEP DURATION
-- =====================================================

-- OBJECTIVE:
-- Measure the linear relationship between daily
-- step counts and recorded sleep duration.

SELECT
    COUNT(*) AS total_records,

    ROUND(
          CORR(
              TotalSteps,
              TotalMinutesAsleep
          ), 4
    ) AS steps_sleep_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- RESULTS:
-- Total matched records: 410
-- Steps vs sleep duration correlation: -0.1903
--
-- CONCLUSION:
-- A weak negative linear relationship was observed
-- between daily steps and sleep duration.
--
-- Higher daily step counts were slightly associated
-- with shorter recorded sleep duration.
--
-- However, the relationship was weak and does not
-- establish a causal relationship.
--
-- Daily steps alone may not be a strong predictor
-- of sleep duration.

-- =====================================================
-- QUERY 3: CORRELATION BETWEEN VERY ACTIVE MINUTES
-- AND SLEEP DURATION
-- =====================================================

-- OBJECTIVE:
-- Measure the linear relationship between very active
-- minutes and recorded sleep duration.

SELECT
    COUNT(*) AS total_records,

    ROUND(
          CORR(
              VeryActiveMinutes,
              TotalMinutesAsleep
          ), 4
    ) AS very_active_sleep_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- RESULTS:
-- Total matched records: 410
-- Very active minutes vs sleep duration:
-- Correlation = -0.0881
--
-- CONCLUSION:
-- A very weak negative linear relationship
-- was observed between very active minutes
-- and sleep duration.
--
-- Very active minutes do not appear to have
-- a meaningful linear association with sleep
-- duration in these matched records.

-- =====================================================
-- QUERY 4: CORRELATION BETWEEN LIGHTLY ACTIVE MINUTES
-- AND SLEEP DURATION
-- =====================================================

-- OBJECTIVE:
-- Measure the linear relationship between lightly
-- active minutes and recorded sleep duration.

SELECT
    COUNT(*) AS total_records,

    ROUND(
          CORR(
              LightlyActiveMinutes,
              TotalMinutesAsleep
          ), 4
    ) AS lightly_active_sleep_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- RESULTS:
-- Total matched records: 410
-- Lightly active minutes vs sleep duration:
-- Correlation = 0.0276
--
-- CONCLUSION:
-- A negligible positive linear relationship
-- was observed between lightly active minutes
-- and sleep duration.
--
-- Lightly active minutes do not appear to have
-- a meaningful linear association with sleep
-- duration in these matched records.

-- =====================================================
-- QUERY 5: CORRELATION BETWEEN SEDENTARY MINUTES
-- AND SLEEP DURATION
-- =====================================================

-- OBJECTIVE:
-- Measure the linear relationship between sedentary
-- minutes and recorded sleep duration.

SELECT
    COUNT(*) AS total_records,

    ROUND(
          CORR(
              SedentaryMinutes,
              TotalMinutesAsleep
          ), 4
    ) AS sedentary_sleep_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- RESULTS:
-- Total matched records: 410
-- Sedentary minutes vs sleep duration:
-- Correlation = -0.6011
--
-- CONCLUSION:
-- A moderately strong negative linear relationship
-- was observed between sedentary minutes and
-- sleep duration.
--
-- Higher sedentary minutes tended to be associated
-- with shorter recorded sleep duration.
--
-- This is an association, not evidence of causation.
-- Differences between users and daily tracking
-- coverage may influence this relationship.

-- =====================================================
-- QUERY 6: USER-LEVEL CORRELATION BETWEEN SEDENTARY
-- MINUTES AND SLEEP DURATION
-- =====================================================

-- OBJECTIVE:
-- Investigate the relationship between sedentary
-- minutes and sleep duration for individual users.

SELECT
    Id,
    COUNT(*) AS recorded_days,

    ROUND(
          CORR(
              SedentaryMinutes,
              TotalMinutesAsleep
          ), 4
    ) AS sedentary_sleep_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`

GROUP BY Id
HAVING COUNT(*) >= 5
ORDER BY sedentary_sleep_correlation;

-- RESULTS:
-- Users included: 18
-- Minimum recorded days per user: 5
-- Negative correlations: 16 users
-- Positive correlations: 2 users
--
-- CONCLUSION:
-- Most users showed a negative relationship between
-- sedentary minutes and sleep duration.
--
-- This suggests that the negative association observed
-- across all 410 matched records is also present within
-- most individual users.
--
-- However, correlation strength varied considerably
-- between users. Results based on fewer recorded days
-- should be interpreted cautiously.
--
-- This analysis does not establish causation.

-- =====================================================
-- QUERY 7: CORRELATION BETWEEN VERY ACTIVE MINUTES
-- AND SLEEP EFFICIENCY
-- =====================================================

-- OBJECTIVE:
-- Examine the linear relationship between very active
-- minutes and estimated sleep efficiency.

SELECT
    COUNT(*) AS total_records,

    ROUND(
          CORR(
              VeryActiveMinutes,
              SAFE_DIVIDE(
                          TotalMinutesAsleep,
                          TotalTimeInBed
              )* 100
          ), 4
              
    ) AS very_active_efficiency_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- FINDINGS:
-- Total matched records: 410
-- Very active minutes vs sleep efficiency:
-- Correlation = +0.0617
--
-- CONCLUSION:
-- A negligible positive linear relationship was
-- observed between very active minutes and
-- sleep efficiency.
--
-- This suggests that higher very active minutes
-- were not meaningfully associated with improved
-- sleep efficiency in this dataset.
--
-- This is an association analysis, not evidence
-- of causation.

-- =====================================================
-- QUERY 8: CORRELATION BETWEEN LIGHTLY ACTIVE MINUTES
-- AND SLEEP EFFICIENCY
-- =====================================================

-- OBJECTIVE:
-- Examine the linear relationship between lightly
-- active minutes and estimated sleep efficiency.

SELECT
    COUNT(*) AS total_records,

    ROUND(
          CORR(
              LightlyActiveMinutes,
              SAFE_DIVIDE(
                          TotalMinutesAsleep,
                          TotalTimeInBed
              )* 100
          ), 4
              
    ) AS lightly_active_efficiency_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- RESULTS:
-- Total matched records: 410
-- Lightly active minutes vs sleep efficiency:
-- Correlation = +0.1320
--
-- CONCLUSION:
-- A weak positive linear relationship was observed
-- between lightly active minutes and sleep efficiency.
--
-- Higher lightly active minutes were slightly
-- associated with higher sleep efficiency.
--
-- However, the relationship is weak and does not
-- establish that light activity improves sleep.

-- =====================================================
-- QUERY 9: CORRELATION BETWEEN SEDENTARY MINUTES
-- AND SLEEP EFFICIENCY
-- =====================================================

-- OBJECTIVE:
-- Examine the linear relationship between sedentary
-- minutes and estimated sleep efficiency.

SELECT
    COUNT(*) AS total_records,

    ROUND(
          CORR(
              SedentaryMinutes,
              SAFE_DIVIDE(
                          TotalMinutesAsleep,
                          TotalTimeInBed
              )* 100
          ), 4
              
    ) AS sedentary_efficiency_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- RESULTS:
-- Total matched records: 410
-- Sedentary minutes vs sleep efficiency:
-- Correlation = +0.0198
--
-- CONCLUSION:
-- Almost no linear relationship was observed
-- between sedentary minutes and sleep efficiency.
--
-- Although sedentary minutes showed a moderate
-- negative relationship with sleep duration in
-- Step 38, this pattern was not observed for
-- sleep efficiency.
--
-- This suggests that sleep duration and sleep
-- efficiency may have different relationships
-- with daily activity patterns.
--
-- Correlation does not establish causation.

-- =====================================================
-- QUERY 10: SUMMARY OF ACTIVITY AND SLEEP
-- CORRELATIONS
-- =====================================================

-- OBJECTIVE:
-- Summarise the correlations between activity
-- measurements, sleep duration and sleep efficiency.

SELECT
    COUNT(*) AS total_records,

    ROUND(
        CORR(
            TotalSteps, 
            TotalMinutesAsleep
        ), 4
    ) AS steps_sleep_correlation,

    ROUND(
        CORR(
            VeryActiveMinutes, 
            TotalMinutesAsleep
        ), 4
    ) AS very_active_sleep_correlation,

    ROUND(
        CORR(
            LightlyActiveMinutes, 
            TotalMinutesAsleep
        ), 4
    ) AS lightly_active_sleep_correlation,

    ROUND(
        CORR(
            SedentaryMinutes, 
            TotalMinutesAsleep
        ), 4
    ) AS sedentary_sleep_correlation,

    ROUND(
          CORR(
              VeryActiveMinutes,
              SAFE_DIVIDE(
                          TotalMinutesAsleep,
                          TotalTimeInBed
              )* 100
          ), 4
              
    ) AS very_active_efficiency_correlation,

    ROUND(
          CORR(
              LightlyActiveMinutes,
              SAFE_DIVIDE(
                          TotalMinutesAsleep,
                          TotalTimeInBed
              )* 100
          ), 4
              
    ) AS lightly_active_efficiency_correlation,

    ROUND(
          CORR(
              SedentaryMinutes,
              SAFE_DIVIDE(
                          TotalMinutesAsleep,
                          TotalTimeInBed
              )* 100
          ), 4
              
    ) AS sedentary_efficiency_correlation

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`;

-- RESULTS:
-- Total matched records: 410
--
-- CORRELATION WITH SLEEP DURATION:
-- Total steps: -0.1903
-- Very active minutes: -0.0881
-- Lightly active minutes: +0.0276
-- Sedentary minutes: -0.6011
--
-- CORRELATION WITH SLEEP EFFICIENCY:
-- Very active minutes: +0.0617
-- Lightly active minutes: +0.1320
-- Sedentary minutes: +0.0198
--
-- KEY FINDINGS:
-- Sedentary minutes showed the strongest
-- observed relationship with sleep duration.
--
-- Other activity measures showed weak
-- relationships with sleep duration.
--
-- All three activity measures showed weak
-- relationships with sleep efficiency.
--
-- LIMITATIONS:
-- Correlations describe associations, not causation.
-- The 410 records represent repeated observations
-- from 24 users, not 410 independent individuals.
-- Results may be influenced by individual differences
-- and incomplete tracking coverage.

-- =====================================================
-- QUERY 11: SLEEP DURATION ACROSS DAILY
-- SEDENTARY-TIME GROUPS
-- =====================================================

-- OBJECTIVE:
-- Compare average sleep duration across different
-- groups based on daily sedentary minutes.

WITH sedentary_groups AS (
    SELECT
        CASE
          WHEN SedentaryMinutes < 480
            THEN 'Below 8 hours'
          WHEN SedentaryMinutes < 720
            THEN '8-12 hours'
          WHEN SedentaryMinutes < 960
            THEN '12-16 hours'
          ELSE '16hours or more'
        END AS sedentary_group,

        CASE
          WHEN SedentaryMinutes < 480 THEN 1
          WHEN SedentaryMinutes < 720 THEN 2
          WHEN SedentaryMinutes < 960 THEN 3
          ELSE 4
        END AS group_order,

        TotalMinutesAsleep

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`
)

SELECT
    sedentary_group,
    COUNT(*) AS total_records,

    ROUND(AVG(TotalMinutesAsleep)/60, 2)
        AS avg_hours_asleep

FROM sedentary_groups

GROUP BY
    sedentary_group,
    group_order

ORDER BY group_order;

-- FINDINGS:
-- Below 8 hours sedentary:
-- 27 records, average sleep = 8.22 hours
--
-- 8-12 hours sedentary:
-- 180 records, average sleep = 7.78 hours
--
-- 12-16 hours sedentary:
-- 179 records, average sleep = 6.58 hours
--
-- 16 hours or more sedentary:
-- 24 records, average sleep = 2.70 hours
--
-- CONCLUSION:
-- Average recorded sleep duration decreased
-- across the sedentary-time groups.
--
-- The 16-hours-or-more group showed particularly
-- low average sleep duration and requires further
-- investigation due to its smaller sample size.
--
-- Results represent user-day records rather than
-- equally weighted individual users.
-- Correlation does not establish causation.

-- =====================================================
-- QUERY 12: INVESTIGATION OF RECORDS WITH 16 HOURS
-- OR MORE OF SEDENTARY TIME
-- =====================================================

-- OBJECTIVE:
-- Inspect records with at least 960 sedentary minutes
-- to investigate the low average sleep duration
-- observed in the highest sedentary-time group.

SELECT
    Id,
    ActivityDate,
    SedentaryMinutes,
    TotalSteps,
    TotalMinutesAsleep,
    
    ROUND(TotalMinutesAsleep /60, 2)
          AS hours_asleep,

    TotalTimeInBed

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`
WHERE SedentaryMinutes >= 960
ORDER BY SedentaryMinutes DESC;

-- FINDINGS:
-- Investigated 24 records with sedentary minutes
-- >= 960 minutes.
--
-- Sedentary minutes ranged from 976 to 1265.
-- Sleep duration ranged from 58 to 437 minutes.
--
-- Most records showed relatively short recorded
-- sleep durations.
--
-- Some users appeared multiple times in this group.
--
-- CONCLUSION:
-- The low average sleep duration in the highest
-- sedentary group was observed across multiple
-- records rather than being caused by one
-- individual extreme record.
--
-- However, incomplete sleep tracking or differences
-- in device usage may influence these results.
--
-- Records were retained because there was
-- insufficient evidence to classify them as invalid.

-- =====================================================
-- QUERY 13: HIGH-SEDENTARY RECORDS BY USER
-- =====================================================

-- OBJECTIVE:
-- Count high-sedentary records for each user and
-- calculate their average sedentary time and sleep
-- duration within this group.

SELECT
    Id,
    COUNT(*) AS high_sedentary_days,
    
    ROUND(AVG(SedentaryMinutes), 2)
        AS avg_sedentary_minutes,

    ROUND(AVG(TotalMinutesAsleep)/60, 2)
        AS avg_hours_sleep

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`
WHERE SedentaryMinutes >= 960
GROUP BY Id
ORDER BY high_sedentary_days DESC;

-- FINDINGS:
-- High-sedentary records: 24
-- Users represented: 13
-- Highest records from one user: 4
-- Users with 2 or more records: 8
-- Users with 1 record: 5
--
-- CONCLUSION:
-- High-sedentary records were distributed across
-- 13 users rather than being concentrated in
-- a single individual.
--
-- However, some users contributed multiple
-- records, so observations are not independent.
--
-- Average sleep duration varied considerably
-- between users within this group.
--
-- Individual averages based on only one or two
-- records should be interpreted cautiously.

-- =====================================================
-- QUERY 14: SLEEP DURATION ACROSS SEDENTARY-TIME
-- GROUPS AT THE USER LEVEL
-- =====================================================

-- OBJECTIVE:
-- Compare average sleep duration across sedentary-time
-- groups after calculating average measurements
-- for each individual user.

WITH user_averages AS (
    SELECT
      Id,
      COUNT(*) AS recorded_days,

      AVG(SedentaryMinutes)
          AS avg_sedentary_minutes,

      AVG(TotalMinutesAsleep)/ 60
        AS avg_hours_asleep

    FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`
    GROUP BY Id
),

sedentary_groups AS (
    SELECT
      Id,
      recorded_days,
      avg_sedentary_minutes,
      avg_hours_asleep,

      CASE
          WHEN avg_sedentary_minutes < 480
            THEN 'Below 8 hours'
          WHEN avg_sedentary_minutes < 720
            THEN '8-12 hours'
          WHEN avg_sedentary_minutes < 960
            THEN '12-16 hours'
          ELSE '16 hours or more'
      END AS sedentary_group,

      CASE
         WHEN avg_sedentary_minutes < 480 THEN 1
         WHEN avg_sedentary_minutes < 720 THEN 2
         WHEN avg_sedentary_minutes < 960 THEN 3
         ELSE 4
      END AS group_order
    
    FROM user_averages
)

SELECT 
    sedentary_group,
    COUNT(*) AS total_users,

    ROUND(AVG(avg_sedentary_minutes),2)
      AS avg_sedentary_minutes,
    
    ROUND(AVG(avg_hours_asleep), 2)
      AS avg_hours_asleep

FROM sedentary_groups
GROUP BY
    sedentary_group,
    group_order

ORDER BY group_order;

-- FINDINGS:
-- Total users: 24
--
-- Below 8 hours sedentary:
-- 1 user, average sleep = 10.87 hours
--
-- 8-12 hours sedentary:
-- 10 users, average sleep = 7.35 hours
--
-- 12-16 hours sedentary:
-- 8 users, average sleep = 6.20 hours
--
-- 16 hours or more sedentary:
-- 5 users, average sleep = 3.41 hours
--
-- CONCLUSION:
-- Average sleep duration decreased across the
-- sedentary-time groups at the user level.
--
-- This pattern was consistent with the daily-record
-- analysis in Step 44.
--
-- Giving each user equal weight did not remove
-- the observed decreasing pattern.
--
-- However, the below-8-hour group contained only
-- one user, and other groups had relatively small
-- sample sizes.
--
-- The relationship is observational and does not
-- establish causation.

-- =====================================================
-- QUERY 15: PREPARE DATA FOR A SCATTER PLOT
-- OF DAILY STEPS AND SLEEP DURATION
-- =====================================================

-- OBJECTIVE:
-- Retrieve daily step counts and sleep duration
-- for visualising their relationship in a scatter plot.

SELECT
    Id,
    ActivityDate,
    TotalSteps,
    
    ROUND(TotalMinutesAsleep/60, 2)
      AS hours_asleep

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`
ORDER BY TotalSteps;

-- =====================================================
-- QUERY 16: SLEEP DURATION ACROSS DAILY
-- SEDENTARY-TIME CATEGORIES
-- =====================================================

-- OBJECTIVE:
-- Compare average sleep duration and the number
-- of represented users across daily sedentary-time
-- categories.

SELECT 
    CASE
      WHEN SedentaryMinutes < 480
        THEN 'Below 8 hours'
      WHEN SedentaryMinutes < 720
        THEN '8-12 hours'
      WHEN SedentaryMinutes < 960
        THEN '12-16 hours'
      ELSE '16 hours or more'
    END AS sedentary_group,

    CASE
      WHEN SedentaryMinutes < 480 THEN 1
      WHEN SedentaryMinutes < 720 THEN 2
      WHEN SedentaryMinutes < 960 THEN 3
      ELSE 4
    END AS group_order,
  
    COUNT(*) AS total_records,
    COUNT(DISTINCT Id) AS total_users,

    ROUND(AVG(TotalMinutesAsleep)/60,2)
      AS avg_hours_asleep

FROM `crypto-isotope-467703-p1.bellabeat.activity_sleep_analysis`
GROUP BY
    sedentary_group,
    group_order

ORDER BY group_order;

-- =====================================================
-- QUERY 17: ACTIVITY INTENSITY BY DAY OF THE WEEK
-- =====================================================

-- OBJECTIVE:
-- Prepare average activity intensity measurements
-- for each day of the week.

SELECT
    EXTRACT(DAYOFWEEK FROM ActivityDate) AS day_order,
    FORMAT_DATE('%A', ActivityDate) AS day_of_week,
    COUNT(*) AS total_records,

    ROUND(AVG(VeryActiveMinutes), 2) 
      AS avg_very_active_minutes,
    
    ROUND(AVG(FairlyActiveMinutes), 2) 
      AS avg_fairly_active_minutes,

    ROUND(AVG(LightlyActiveMinutes), 2)
      AS avg_lightly_active_minutes

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`
GROUP BY
  day_order,
  day_of_week

ORDER BY day_order;
    
-- =====================================================
-- QUERY 18: WEEKDAY VS WEEKEND ACTIVITY INTENSITY
-- =====================================================

-- OBJECTIVE:
-- Prepare average activity measurements for comparing
-- weekday and weekend activity patterns.

SELECT
    CASE
      WHEN EXTRACT(DAYOFWEEK FROM ActivityDate) IN (1, 7)
        THEN 'Weekend'
      ELSE 'Weekday'
    END AS day_type,

    COUNT(*) AS total_records,

    ROUND(AVG(TotalSteps), 2) 
      AS avg_daily_steps,

    ROUND(AVG(VeryActiveMinutes), 2) 
      AS avg_very_active_minutes,

    ROUND(AVG(FairlyActiveMinutes), 2) 
      AS avg_fairly_active_minutes,

    ROUND(AVG(LightlyActiveMinutes), 2) 
      AS lightly_active_minutes,
    
    ROUND(AVG(SedentaryMinutes), 2) 
      AS avg_sedentary_minutes

FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`

GROUP BY day_type

ORDER BY
    CASE  
      WHEN day_type = 'Weekday' THEN 1
      ELSE 2
    END;

-- =====================================================
-- QUERY 19: PREPARE USER-LEVEL ACTIVITY DATA
-- FOR VISUALISATION
-- =====================================================

-- OBJECTIVE:
-- Calculate average daily steps and recorded days
-- for each user, and assign anonymised user labels
-- for visualisation.

WITH user_activity AS(
    SELECT
        Id,
        COUNT(*) AS recorded_days,
        AVG(TotalSteps) AS avg_daily_steps

    FROM `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`
    GROUP BY Id
    
)

SELECT
    CONCAT(
          'User',
          LPAD(
              CAST(ROW_NUMBER() OVER (ORDER BY Id) AS STRING),2, '0'
          )
    ) AS user_label,

    recorded_days,
    ROUND(avg_daily_steps, 2) AS avg_daily_steps

FROM user_activity
ORDER BY avg_daily_steps;

-- =====================================================
-- QUERY 20: PREPARE USER-LEVEL SLEEP DATA
-- FOR VISUALISATION
-- =====================================================

-- OBJECTIVE:
-- Calculate average sleep duration and recorded days
-- for each user, and assign anonymised user labels
-- for visualisation.

WITH user_sleep AS(
    SELECT
        Id,
        COUNT(*) AS recorded_days,
        AVG(TotalMinutesAsleep)/60 AS avg_hours_asleep

    FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`
    GROUP BY Id
    
)

SELECT
    CONCAT(
          'User',
          LPAD(
              CAST(ROW_NUMBER() OVER (ORDER BY Id) AS STRING),2, '0'
          )
    ) AS user_label,

    recorded_days,
    ROUND(avg_hours_asleep, 2) AS avg_hours_asleep

FROM user_sleep
ORDER BY avg_hours_asleep;


-- =====================================================
-- QUERY 21: PREPARE USER-LEVEL SLEEP SUMMARY
-- FOR VISUALISATION
-- =====================================================

-- OBJECTIVE:
-- Calculate each user's recorded sleep days,
-- average sleep duration, average time in bed
-- and estimated sleep efficiency.
-- Assign anonymised user labels for visualisation.

SELECT
    CONCAT(
        'User',
        LPAD(   
            CAST(ROW_NUMBER() OVER (ORDER BY Id) AS STRING),2 ,'0'
        )
    ) AS user_label,
    
    COUNT(*) AS recorded_sleep_days,

    ROUND(AVG(
            TotalMinutesAsleep)/ 60, 2) AS avg_hours_asleep,

    ROUND(AVG(
            TotalTimeInBed)/60, 2) AS avg_hours_in_bed,
    
    ROUND(
          AVG(
              SAFE_DIVIDE(
                  TotalMinutesAsleep,
                  TotalTimeInBed
              ) * 100
          ), 2
    ) AS avg_sleep_efficiency

FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_clean_final`
GROUP BY Id
ORDER BY avg_hours_asleep DESC;



