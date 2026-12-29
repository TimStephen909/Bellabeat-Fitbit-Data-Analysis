-- =====================================================
-- Bellabeat Capstone Project
-- File: 12_create_cleaned_daily_activity.sql
-- Stage: Process (Data Cleaning)
-- =====================================================

-- PURPOSE:
-- Create a separate cleaned daily activity table for
-- subsequent data-quality checks and analysis.

-- OBJECTIVE:
-- Preserve the original activity records while preparing
-- a separate dataset for analysis.

-- CLEANING DECISIONS:
-- No duplicate user-date combinations were identified.
-- No missing values were identified in the checked fields.
-- Zero-step records are retained.
-- Unusually high activity records are retained.
-- Distance discrepancies are documented but not modified.

-- =====================================================
-- QUERY 1: Create the cleaned daily activity table
-- =====================================================

CREATE OR REPLACE TABLE
crypto-isotope-467703-p1.bellabeat.daily_activity_clean AS

SELECT * 
FROM `crypto-isotope-467703-p1.bellabeat.daily_activity`;

-- =====================================================
-- QUERY 2: Verify the cleaned daily activity table
-- =====================================================

-- PURPOSE:
-- Verify the total records, unique users, and date range
-- in the newly created cleaned activity table.

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT Id) AS unique_users,
    MIN(ActivityDate) AS first_activity_date,
    MAX(ActivityDate) AS last_activity_date
FROM
    `crypto-isotope-467703-p1.bellabeat.daily_activity_clean`;

-- FINDINGS:
-- Total records: 940
-- Unique users: 33
-- First activity date: 2016-04-12
-- Last activity date: 2016-05-12

-- CONCLUSION:
-- The cleaned daily activity table was successfully
-- created and verified.
-- All 940 records were retained.
-- The original source table remains unchanged.