-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 06_group_by_and_having.sql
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
-- This script validates SQL GROUP BY and HAVING clauses.
--
-- The objective is to verify that records are grouped correctly
-- and that aggregated results can be filtered using the HAVING
-- clause.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_049
-- Test Objective:
-- Verify the number of customers per store.
--
-- Expected Result:
-- The query returns the total number of customers for each store.
-- ============================================================

SELECT
    store_id,
    COUNT(*) AS total_customers
FROM customer
GROUP BY store_id;


-- ============================================================
-- Test Case ID: TC_SQL_050
-- Test Objective:
-- Verify the number of films per rating.
--
-- Expected Result:
-- The query returns the total number of films for each rating.
-- ============================================================

SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating;


-- ============================================================
-- Test Case ID: TC_SQL_051
-- Test Objective:
-- Verify the total payment amount per customer.
--
-- Expected Result:
-- The query returns the total payment amount for each customer.
-- ============================================================

SELECT
    customer_id,
    SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id;


-- ============================================================
-- Test Case ID: TC_SQL_052
-- Test Objective:
-- Verify customers whose total payments exceed 100.
--
-- Expected Result:
-- Only customers with total payments greater than 100 are returned.
-- ============================================================

SELECT
    customer_id,
    SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id
HAVING SUM(amount) > 100;


-- ============================================================
-- Test Case ID: TC_SQL_053
-- Test Objective:
-- Verify average payment amount per customer.
--
-- Expected Result:
-- The query returns the average payment amount for each customer.
-- ============================================================

SELECT
    customer_id,
    AVG(amount) AS average_payment
FROM payment
GROUP BY customer_id;


-- ============================================================
-- Test Case ID: TC_SQL_054
-- Test Objective:
-- Verify the number of rentals per customer.
--
-- Expected Result:
-- The query returns the total number of rentals for each customer.
-- ============================================================

SELECT
    customer_id,
    COUNT(*) AS total_rentals
FROM rental
GROUP BY customer_id;


-- ============================================================
-- Test Case ID: TC_SQL_055
-- Test Objective:
-- Verify customers with more than 30 rentals.
--
-- Expected Result:
-- Only customers with more than 30 rentals are displayed.
-- ============================================================

SELECT
    customer_id,
    COUNT(*) AS total_rentals
FROM rental
GROUP BY customer_id
HAVING COUNT(*) > 30;


-- ============================================================
-- Test Case ID: TC_SQL_056
-- Test Objective:
-- Verify the average film length per rating.
--
-- Expected Result:
-- The query returns the average film length for each rating.
-- ============================================================

SELECT
    rating,
    AVG(length) AS average_length
FROM film
GROUP BY rating;


-- ============================================================
-- Test Case ID: TC_SQL_057
-- Test Objective:
-- Verify the total replacement cost per rating.
--
-- Expected Result:
-- The query returns the total replacement cost grouped by rating.
-- ============================================================

SELECT
    rating,
    SUM(replacement_cost) AS total_replacement_cost
FROM film
GROUP BY rating;


-- ============================================================
-- Test Case ID: TC_SQL_058
-- Test Objective:
-- Verify ratings with more than 200 films.
--
-- Expected Result:
-- Only ratings containing more than 200 films are displayed.
-- ============================================================

SELECT
    rating,
    COUNT(*) AS total_films
FROM film
GROUP BY rating
HAVING COUNT(*) > 200;