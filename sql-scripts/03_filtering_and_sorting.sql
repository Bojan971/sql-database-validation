-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 03_filtering_and_sorting.sql
--
-- Database:
-- Sakila
--
-- Author:
-- Bojan Djordjevic
--
-- Version:
-- 1.0
--
-- Last Updated:
-- July 2026
-- ============================================================

-- ============================================================
-- Description:
-- This script validates SQL filtering and sorting operations
-- using the WHERE, LIKE, BETWEEN, IN, ORDER BY, LIMIT,
-- IS NULL, and IS NOT NULL clauses.
--
-- The objective is to verify that records can be filtered
-- and sorted correctly according to different search criteria.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_019
-- Test Objective:
-- Verify filtering by customer first name.
--
-- Expected Result:
-- Only customers with the first name 'MARY' are returned.
-- ============================================================

SELECT *
FROM customer
WHERE first_name = 'MARY';


-- ============================================================
-- Test Case ID: TC_SQL_020
-- Test Objective:
-- Verify filtering using the LIKE operator.
--
-- Expected Result:
-- Only customers whose first name starts with 'A' are returned.
-- ============================================================

SELECT *
FROM customer
WHERE first_name LIKE 'A%';


-- ============================================================
-- Test Case ID: TC_SQL_021
-- Test Objective:
-- Verify filtering using the BETWEEN operator.
--
-- Expected Result:
-- Only payments between 2.00 and 5.00 are returned.
-- ============================================================

SELECT *
FROM payment
WHERE amount BETWEEN 2.00 AND 5.00;


-- ============================================================
-- Test Case ID: TC_SQL_022
-- Test Objective:
-- Verify filtering using the IN operator.
--
-- Expected Result:
-- Only customers belonging to stores 1 and 2 are returned.
-- ============================================================

SELECT *
FROM customer
WHERE store_id IN (1, 2);


-- ============================================================
-- Test Case ID: TC_SQL_023
-- Test Objective:
-- Verify ascending sorting by customer last name.
--
-- Expected Result:
-- Customers are sorted alphabetically by last name.
-- ============================================================

SELECT *
FROM customer
ORDER BY last_name ASC;


-- ============================================================
-- Test Case ID: TC_SQL_024
-- Test Objective:
-- Verify descending sorting by payment amount.
--
-- Expected Result:
-- Payments are displayed from the highest amount to the lowest.
-- ============================================================

SELECT *
FROM payment
ORDER BY amount DESC;


-- ============================================================
-- Test Case ID: TC_SQL_025
-- Test Objective:
-- Verify the LIMIT clause.
--
-- Expected Result:
-- Only the first five film records are returned.
-- ============================================================

SELECT *
FROM film
LIMIT 5;


-- ============================================================
-- Test Case ID: TC_SQL_026
-- Test Objective:
-- Verify filtering using multiple WHERE conditions.
--
-- Expected Result:
-- Only active customers from store 1 are returned.
-- ============================================================

SELECT *
FROM customer
WHERE active = 1
AND store_id = 1;


-- ============================================================
-- Test Case ID: TC_SQL_027
-- Test Objective:
-- Verify filtering of NULL values.
--
-- Expected Result:
-- Any records with NULL values in the return_date column are returned.
-- ============================================================

SELECT *
FROM rental
WHERE return_date IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_028
-- Test Objective:
-- Verify filtering of NOT NULL values.
--
-- Expected Result:
-- Only records with populated return_date values are returned.
-- ============================================================

SELECT *
FROM rental
WHERE return_date IS NOT NULL;