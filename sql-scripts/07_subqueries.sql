-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 07_subqueries.sql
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
-- This script validates SQL subqueries used for advanced
-- database testing and data verification.
--
-- The objective is to verify that nested queries return
-- accurate and consistent results when used in different
-- validation scenarios.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_059
-- Test Objective:
-- Verify films with rental duration above the average.
--
-- Expected Result:
-- Only films whose rental_duration is greater than the
-- average rental duration are returned.
-- ============================================================

SELECT
    film_id,
    title,
    rental_duration
FROM film
WHERE rental_duration >
(
    SELECT AVG(rental_duration)
    FROM film
);


-- ============================================================
-- Test Case ID: TC_SQL_060
-- Test Objective:
-- Verify customers whose total payment is greater than
-- the average payment amount.
--
-- Expected Result:
-- Customers with payments above the average are displayed.
-- ============================================================

SELECT *
FROM payment
WHERE amount >
(
    SELECT AVG(amount)
    FROM payment
);


-- ============================================================
-- Test Case ID: TC_SQL_061
-- Test Objective:
-- Verify the customer(s) who made the highest payment.
--
-- Expected Result:
-- The query returns payment records with the maximum amount.
-- ============================================================

SELECT *
FROM payment
WHERE amount =
(
    SELECT MAX(amount)
    FROM payment
);


-- ============================================================
-- Test Case ID: TC_SQL_062
-- Test Objective:
-- Verify films with replacement cost higher than average.
--
-- Expected Result:
-- Only films whose replacement cost exceeds the average
-- replacement cost are returned.
-- ============================================================

SELECT
    film_id,
    title,
    replacement_cost
FROM film
WHERE replacement_cost >
(
    SELECT AVG(replacement_cost)
    FROM film
);


-- ============================================================
-- Test Case ID: TC_SQL_063
-- Test Objective:
-- Verify customers who have made at least one payment.
--
-- Expected Result:
-- Only customers with payment records are returned.
-- ============================================================

SELECT
    customer_id,
    first_name,
    last_name
FROM customer c
WHERE EXISTS
(
    SELECT 1
    FROM payment p
    WHERE p.customer_id = c.customer_id
);


-- ============================================================
-- Test Case ID: TC_SQL_064
-- Test Objective:
-- Verify customers without payment records.
--
-- Expected Result:
-- Customers without matching payment records are returned.
-- ============================================================

SELECT
    customer_id,
    first_name,
    last_name
FROM customer c
WHERE NOT EXISTS
(
    SELECT 1
    FROM payment p
    WHERE p.customer_id = c.customer_id
);


-- ============================================================
-- Test Case ID: TC_SQL_065
-- Test Objective:
-- Verify films available in inventory.
--
-- Expected Result:
-- Only films that exist in the inventory table are returned.
-- ============================================================

SELECT
    film_id,
    title
FROM film
WHERE film_id IN
(
    SELECT film_id
    FROM inventory
);


-- ============================================================
-- Test Case ID: TC_SQL_066
-- Test Objective:
-- Verify customers who have rented films.
--
-- Expected Result:
-- Only customers with rental records are returned.
-- ============================================================

SELECT
    customer_id,
    first_name,
    last_name
FROM customer
WHERE customer_id IN
(
    SELECT customer_id
    FROM rental
);


-- ============================================================
-- Test Case ID: TC_SQL_067
-- Test Objective:
-- Verify films longer than the average film length.
--
-- Expected Result:
-- Only films with a length above the average are returned.
-- ============================================================

SELECT
    title,
    length
FROM film
WHERE length >
(
    SELECT AVG(length)
    FROM film
);


-- ============================================================
-- Test Case ID: TC_SQL_068
-- Test Objective:
-- Verify customers whose total payment exceeds 150.
--
-- Expected Result:
-- Customers with total payments greater than 150 are returned.
-- ============================================================

SELECT
    customer_id,
    SUM(amount) AS total_payment
FROM payment
GROUP BY customer_id
HAVING SUM(amount) >
(
    SELECT AVG(total_payment)
    FROM
    (
        SELECT
            customer_id,
            SUM(amount) AS total_payment
        FROM payment
        GROUP BY customer_id
    ) AS payment_summary
);