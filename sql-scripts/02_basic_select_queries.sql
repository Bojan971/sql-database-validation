-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 02_basic_select_queries.sql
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
-- This script validates basic SQL SELECT statements used to
-- retrieve data from the Sakila database.
--
-- The objective is to verify that records can be successfully
-- retrieved from different tables before performing more
-- advanced SQL validation.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_009
-- Test Objective:
-- Verify that all actor records are displayed.
--
-- Expected Result:
-- The query returns all records from the actor table.
-- ============================================================

SELECT *
FROM actor;


-- ============================================================
-- Test Case ID: TC_SQL_010
-- Test Objective:
-- Verify that all customer records are displayed.
--
-- Expected Result:
-- The query returns all records from the customer table.
-- ============================================================

SELECT *
FROM customer;


-- ============================================================
-- Test Case ID: TC_SQL_011
-- Test Objective:
-- Verify that all film records are displayed.
--
-- Expected Result:
-- The query returns all records from the film table.
-- ============================================================

SELECT *
FROM film;


-- ============================================================
-- Test Case ID: TC_SQL_012
-- Test Objective:
-- Display customer first and last names.
--
-- Expected Result:
-- Only the first_name and last_name columns are displayed.
-- ============================================================

SELECT
    first_name,
    last_name
FROM customer;


-- ============================================================
-- Test Case ID: TC_SQL_013
-- Test Objective:
-- Display all film titles.
--
-- Expected Result:
-- The query returns the title column for every film.
-- ============================================================

SELECT title
FROM film;


-- ============================================================
-- Test Case ID: TC_SQL_014
-- Test Objective:
-- Display all payment amounts.
--
-- Expected Result:
-- The query returns every payment amount.
-- ============================================================

SELECT amount
FROM payment;


-- ============================================================
-- Test Case ID: TC_SQL_015
-- Test Objective:
-- Display rental dates.
--
-- Expected Result:
-- Rental dates are successfully displayed.
-- ============================================================

SELECT rental_date
FROM rental;


-- ============================================================
-- Test Case ID: TC_SQL_016
-- Test Objective:
-- Display inventory records.
--
-- Expected Result:
-- All inventory records are returned.
-- ============================================================

SELECT *
FROM inventory;


-- ============================================================
-- Test Case ID: TC_SQL_017
-- Test Objective:
-- Display available languages.
--
-- Expected Result:
-- All language records are displayed.
-- ============================================================

SELECT *
FROM language;


-- ============================================================
-- Test Case ID: TC_SQL_018
-- Test Objective:
-- Verify that LIMIT returns the expected number of rows.
--
-- Expected Result:
-- Only the first 10 actor records are returned.
-- ============================================================

SELECT *
FROM actor
LIMIT 10;


