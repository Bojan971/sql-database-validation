-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 09_business_validation.sql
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
-- This script validates business rules implemented in the
-- Sakila database.
--
-- The objective is to verify that business data complies
-- with predefined application rules and expected behaviour.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_079
-- Test Objective:
-- Verify active customers.
--
-- Expected Result:
-- Only active customers are returned.
-- ============================================================

SELECT *
FROM customer
WHERE active = 1;


-- ============================================================
-- Test Case ID: TC_SQL_080
-- Test Objective:
-- Verify inactive customers.
--
-- Expected Result:
-- Only inactive customers are returned.
-- ============================================================

SELECT *
FROM customer
WHERE active = 0;


-- ============================================================
-- Test Case ID: TC_SQL_081
-- Test Objective:
-- Verify rental records that have not been returned.
--
-- Expected Result:
-- Rentals with NULL return_date are displayed.
-- ============================================================

SELECT *
FROM rental
WHERE return_date IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_082
-- Test Objective:
-- Verify payment amounts greater than zero.
--
-- Expected Result:
-- No payment amount should be less than or equal to zero.
-- ============================================================

SELECT *
FROM payment
WHERE amount <= 0;


-- ============================================================
-- Test Case ID: TC_SQL_083
-- Test Objective:
-- Verify inventory assigned to films.
--
-- Expected Result:
-- Every inventory item should reference an existing film.
-- ============================================================

SELECT
    i.inventory_id,
    i.film_id
FROM inventory i
LEFT JOIN film f
ON i.film_id = f.film_id
WHERE f.film_id IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_084
-- Test Objective:
-- Verify valid rental rates.
--
-- Expected Result:
-- Rental rate should always be greater than zero.
-- ============================================================

SELECT *
FROM film
WHERE rental_rate <= 0;


-- ============================================================
-- Test Case ID: TC_SQL_085
-- Test Objective:
-- Verify customers assigned to valid addresses.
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


-- ============================================================
-- Test Case ID: TC_SQL_086
-- Test Objective:
-- Verify stores assigned to valid managers.
--
-- Expected Result:
-- Every store should reference an existing staff member.
-- ============================================================

SELECT
    s.store_id,
    s.manager_staff_id
FROM store s
LEFT JOIN staff st
ON s.manager_staff_id = st.staff_id
WHERE st.staff_id IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_087
-- Test Objective:
-- Verify staff assigned to valid stores.
--
-- Expected Result:
-- Every staff member should belong to an existing store.
-- ============================================================

SELECT
    st.staff_id,
    st.store_id
FROM staff st
LEFT JOIN store s
ON st.store_id = s.store_id
WHERE s.store_id IS NULL;


-- ============================================================
-- Test Case ID: TC_SQL_088
-- Test Objective:
-- Verify customers associated with existing stores.
--
-- Expected Result:
-- Every customer should belong to a valid store.
-- ============================================================

SELECT
    c.customer_id,
    c.store_id
FROM customer c
LEFT JOIN store s
ON c.store_id = s.store_id
WHERE s.store_id IS NULL;