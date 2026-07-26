-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 10_final_validation.sql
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
-- This script performs the final database validation by
-- executing summary checks across the Sakila database.
--
-- The objective is to verify database completeness,
-- consistency, and overall integrity after all validation
-- scenarios have been executed.
-- ============================================================

-- ============================================================
-- Test Case ID: TC_SQL_089
-- Test Objective:
-- Verify the total number of customers.
--
-- Expected Result:
-- The total number of customer records is returned.
-- ============================================================

SELECT COUNT(*) AS total_customers
FROM customer;

-- ============================================================
-- Test Case ID: TC_SQL_090
-- Test Objective:
-- Verify the total number of films.
--
-- Expected Result:
-- The total number of film records is returned.
-- ============================================================

SELECT COUNT(*) AS total_films
FROM film;

-- ============================================================
-- Test Case ID: TC_SQL_091
-- Test Objective:
-- Verify the total number of rentals.
--
-- Expected Result:
-- The total number of rental records is returned.
-- ============================================================

SELECT COUNT(*) AS total_rentals
FROM rental;

-- ============================================================
-- Test Case ID: TC_SQL_092
-- Test Objective:
-- Verify the total number of payment records.
--
-- Expected Result:
-- The total number of payment records is returned.
-- ============================================================

SELECT COUNT(*) AS total_payments
FROM payment;

-- ============================================================
-- Test Case ID: TC_SQL_093
-- Test Objective:
-- Verify referential integrity between Customer and Address.
--
-- Expected Result:
-- No orphan customer records should exist.
-- ============================================================

SELECT
    c.customer_id,
    c.address_id
FROM customer c
LEFT JOIN address a
ON c.address_id = a.address_id
WHERE a.address_id IS NULL;

-- ============================================================
-- Test Case ID: TC_SQL_094
-- Test Objective:
-- Verify referential integrity between Inventory and Film.
--
-- Expected Result:
-- No orphan inventory records should exist.
-- ============================================================

SELECT
    i.inventory_id,
    i.film_id
FROM inventory i
LEFT JOIN film f
ON i.film_id = f.film_id
WHERE f.film_id IS NULL;

-- ============================================================
-- Test Case ID: TC_SQL_095
-- Test Objective:
-- Verify duplicate customer email addresses.
--
-- Expected Result:
-- No duplicate email addresses should exist.
-- ============================================================

SELECT
    email,
    COUNT(*) AS occurrences
FROM customer
GROUP BY email
HAVING COUNT(*) > 1;

-- ============================================================
-- Test Case ID: TC_SQL_096
-- Test Objective:
-- Verify customers with NULL mandatory fields.
--
-- Expected Result:
-- No customer should contain NULL values in mandatory fields.
-- ============================================================

SELECT *
FROM customer
WHERE first_name IS NULL
   OR last_name IS NULL
   OR email IS NULL;

-- ============================================================
-- Test Case ID: TC_SQL_097
-- Test Objective:
-- Verify payment values.
--
-- Expected Result:
-- No payment amount should be less than or equal to zero.
-- ============================================================

SELECT *
FROM payment
WHERE amount <= 0;

-- ============================================================
-- Test Case ID: TC_SQL_098
-- Test Objective:
-- Perform final database health check.
--
-- Expected Result:
-- Database summary statistics are displayed successfully.
-- ============================================================

SELECT
    (SELECT COUNT(*) FROM customer)  AS customers,
    (SELECT COUNT(*) FROM film)      AS films,
    (SELECT COUNT(*) FROM rental)    AS rentals,
    (SELECT COUNT(*) FROM payment)   AS payments,
    (SELECT COUNT(*) FROM inventory) AS inventory_items,
    (SELECT COUNT(*) FROM staff)     AS staff_members,
    (SELECT COUNT(*) FROM store)     AS stores;