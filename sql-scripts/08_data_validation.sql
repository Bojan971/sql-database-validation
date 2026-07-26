-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 08_data_validation.sql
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
-- This script validates database integrity and data quality.
--
-- The objective is to identify duplicate records, NULL values,
-- orphan records, and verify referential integrity within the
-- Sakila database.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_069
-- Test Objective:
-- Verify duplicate email addresses.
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
-- Test Case ID: TC_SQL_070
-- Test Objective:
-- Verify duplicate customer IDs.
--
-- Expected Result:
-- No duplicate customer IDs should exist.
-- ============================================================

SELECT
    customer_id,
    COUNT(*) AS occurrences
FROM customer
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- ============================================================
-- Test Case ID: TC_SQL_071
-- Test Objective:
-- Verify NULL email values.
--
-- Expected Result:
-- No customer should have a NULL email.
-- ============================================================

SELECT *
FROM customer
WHERE email IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_072
-- Test Objective:
-- Verify NULL address values.
--
-- Expected Result:
-- No address should contain NULL values.
-- ============================================================

SELECT *
FROM address
WHERE address IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_073
-- Test Objective:
-- Verify orphan rental records.
--
-- Expected Result:
-- Every rental should reference an existing customer.
-- ============================================================

SELECT
    r.rental_id,
    r.customer_id
FROM rental r
LEFT JOIN customer c
ON r.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_074
-- Test Objective:
-- Verify orphan payment records.
--
-- Expected Result:
-- Every payment should reference an existing customer.
-- ============================================================

SELECT
    p.payment_id,
    p.customer_id
FROM payment p
LEFT JOIN customer c
ON p.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_075
-- Test Objective:
-- Verify orphan inventory records.
--
-- Expected Result:
-- Every inventory record should reference an existing film.
-- ============================================================

SELECT
    i.inventory_id,
    i.film_id
FROM inventory i
LEFT JOIN film f
ON i.film_id = f.film_id
WHERE f.film_id IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_076
-- Test Objective:
-- Verify mandatory customer names.
--
-- Expected Result:
-- Customer first_name and last_name should never be NULL.
-- ============================================================

SELECT *
FROM customer
WHERE first_name IS NULL
OR last_name IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_077
-- Test Objective:
-- Verify duplicate film titles.
--
-- Expected Result:
-- Display duplicate film titles, if any exist.
-- ============================================================

SELECT
    title,
    COUNT(*) AS occurrences
FROM film
GROUP BY title
HAVING COUNT(*) > 1;


-- ============================================================
-- Test Case ID: TC_SQL_078
-- Test Objective:
-- Verify referential integrity between customer and address.
--
-- Expected Result:
-- Every customer should reference an existing address.
-- ============================================================

SELECT
    c.customer_id,
    c.address_id
FROM customer c
LEFT JOIN address a
ON c.address_id = a.address_id
WHERE a.address_id IS NULL;