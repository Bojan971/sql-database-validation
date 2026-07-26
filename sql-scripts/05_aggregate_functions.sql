-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 05_aggregate_functions.sql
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
-- This script validates SQL aggregate functions used for
-- database testing and data analysis.
--
-- The objective is to verify that aggregate calculations
-- produce accurate and consistent results.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_039
-- Test Objective:
-- Verify the total number of customers.
--
-- Expected Result:
-- The query returns the total number of customer records.
-- ============================================================

SELECT COUNT(*) AS total_customers
FROM customer;


-- ============================================================
-- Test Case ID: TC_SQL_040
-- Test Objective:
-- Verify the total payment amount.
--
-- Expected Result:
-- The query returns the sum of all payment amounts.
-- ============================================================

SELECT SUM(amount) AS total_payments
FROM payment;


-- ============================================================
-- Test Case ID: TC_SQL_041
-- Test Objective:
-- Verify the average payment amount.
--
-- Expected Result:
-- The query returns the average payment value.
-- ============================================================

SELECT AVG(amount) AS average_payment
FROM payment;


-- ============================================================
-- Test Case ID: TC_SQL_042
-- Test Objective:
-- Verify the highest payment amount.
--
-- Expected Result:
-- The query returns the maximum payment value.
-- ============================================================

SELECT MAX(amount) AS highest_payment
FROM payment;


-- ============================================================
-- Test Case ID: TC_SQL_043
-- Test Objective:
-- Verify the lowest payment amount.
--
-- Expected Result:
-- The query returns the minimum payment value.
-- ============================================================

SELECT MIN(amount) AS lowest_payment
FROM payment;


-- ============================================================
-- Test Case ID: TC_SQL_044
-- Test Objective:
-- Verify the number of unique customers who made payments.
--
-- Expected Result:
-- The query returns the count of distinct customer IDs.
-- ============================================================

SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM payment;


-- ============================================================
-- Test Case ID: TC_SQL_045
-- Test Objective:
-- Verify the average rental duration.
--
-- Expected Result:
-- The query returns the average rental duration.
-- ============================================================

SELECT AVG(rental_duration) AS average_rental_duration
FROM film;


-- ============================================================
-- Test Case ID: TC_SQL_046
-- Test Objective:
-- Verify the total number of films.
--
-- Expected Result:
-- The query returns the total number of film records.
-- ============================================================

SELECT COUNT(*) AS total_films
FROM film;


-- ============================================================
-- Test Case ID: TC_SQL_047
-- Test Objective:
-- Verify the longest film length.
--
-- Expected Result:
-- The query returns the maximum film length.
-- ============================================================

SELECT MAX(length) AS longest_film
FROM film;


-- ============================================================
-- Test Case ID: TC_SQL_048
-- Test Objective:
-- Verify the shortest film length.
--
-- Expected Result:
-- The query returns the minimum film length.
-- ============================================================

SELECT MIN(length) AS shortest_film
FROM film;