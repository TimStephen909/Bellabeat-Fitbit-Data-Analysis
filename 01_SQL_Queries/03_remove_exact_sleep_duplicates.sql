-- =====================================================
-- Bellabeat Capstone Project
-- File: 03_remove_exact_sleep_duplicates.sql
-- Stage: Process (Data Cleaning)
-- =====================================================

-- PURPOSE:
-- Remove exact duplicate records from the raw sleep
-- dataset.

-- BACKGROUND:
-- The duplicate investigation identified three
-- user-date combinations containing two identical rows
-- each.

-- OBJECTIVE:
-- Create a cleaned sleep dataset by retaining only
-- distinct records.

-- DATA HANDLING:
-- The original raw dataset is preserved to maintain
-- data integrity and allow the cleaning process to be
-- reproduced.

-- QUERY:

CREATE OR REPLACE TABLE 
crypto-isotope-467703-p1.bellabeat.sleep_day_clean AS

SELECT DISTINCT *
FROM `crypto-isotope-467703-p1.bellabeat.sleep_day_raw`

-- FINDINGS:
-- Original dataset: 413 records
-- Cleaned dataset: 410 records
-- Unique users retained: 24
-- Three extra duplicate rows were removed.

-- CONCLUSION:
-- Exact duplicate records were successfully removed.
-- The cleaned sleep dataset is retained for subsequent
-- data-quality checks and analysis.
