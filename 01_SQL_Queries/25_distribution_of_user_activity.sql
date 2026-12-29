-- =====================================================
-- Bellabeat Capstone Project
-- File: 25_distribution_of_user_activity.sql
-- Stage: Analyze (Daily Activity Analysis)
-- =====================================================

-- PURPOSE:
-- Examine the distribution of average daily steps
-- across individual Fitbit users.

-- OBJECTIVE:
-- Compare the mean and median of user-level
-- average daily step counts.

-- QUERY:

WITH user_activity AS (
    SELECT
        Id,
        COUNT(*) AS recorded_days,
        AVG(TotalSteps) AS avg_daily_steps
    FROM   `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`
    GROUP BY Id
)

SELECT
    COUNT(*) AS total_users,

    ROUND(AVG(avg_daily_steps), 2) AS average_of_user_averages,

    ROUND(
          APPROX_QUANTILES(avg_daily_steps, 100)[OFFSET(50)], 2
    ) AS median_user_average_steps,

    ROUND(MIN(avg_daily_steps), 2) AS lowest_user_average,

    ROUND(MAX(avg_daily_steps), 2) AS highest_user_average

FROM user_activity;

-- RESULTS:
-- Total users: 33
-- Average of user averages: 7,519.27 steps
-- Median user average: 7,282.97 steps
-- Lowest user average: 916.13 steps
-- Highest user average: 16,040.03 steps
--
-- CONCLUSION:
-- The average of individual user averages was slightly
-- lower than the overall daily-record average.
--
-- The median user average was lower than the mean
-- of user averages, suggesting that some users with
-- higher activity levels may influence the mean.
--
-- Both the mean and median will be considered when
-- describing typical user activity levels.
