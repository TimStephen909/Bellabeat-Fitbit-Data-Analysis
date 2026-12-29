-- =====================================================
-- Bellabeat Capstone Project
-- File: 22_weekday_vs_weekend_activity.sql
-- Stage: Analyze (Daily Activity Analysis)
-- =====================================================

-- PURPOSE:
-- Compare daily activity patterns between weekdays
-- and weekends.

-- OBJECTIVE:
-- Determine whether average activity measurements
-- differ between weekdays and weekends.

-- QUERY:

SELECT
    CASE
        WHEN EXTRACT(DAYOFWEEK FROM ActivityDate) IN (1,7)
            THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,

    COUNT(*) AS total_records,

    ROUND(AVG(TotalSteps), 2) AS avg_steps,

    ROUND(AVG(TotalDistance), 2) AS avg_distance,

    ROUND(AVG(Calories), 2) AS avg_calories

FROM  `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`

GROUP BY day_type
ORDER BY day_type;


-- RESULTS:
-- Weekday:
-- Total records: 695
-- Average steps: 7,668.70
-- Average distance: 5.51 km
-- Average calories: 2,301.52
--
-- Weekend:
-- Total records: 245
-- Average steps: 7,550.57
-- Average distance: 5.45 km
-- Average calories: 2,309.55
--
-- CONCLUSION:
-- Average weekday steps were approximately 118 higher
-- than average weekend steps.
-- Average distance was also slightly higher on weekdays,
-- while average calories were marginally higher on weekends.
-- Overall, weekday and weekend activity measurements
-- were relatively similar in this dataset.
-- These findings are descriptive and do not establish
-- the reasons for the observed differences.

