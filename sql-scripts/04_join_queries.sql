-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 04_join_queries.sql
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
-- This script validates table relationships using SQL JOIN
-- operations. The objective is to verify referential integrity
-- and ensure that related data is correctly linked across the
-- Sakila database.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_029
-- Test Objective:
-- Verify the relationship between Customer and Address.
--
-- Expected Result:
-- Each customer is displayed together with the corresponding
-- address.
-- ============================================================

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    a.address
FROM customer c
INNER JOIN address a
ON c.address_id = a.address_id;


-- ============================================================
-- Test Case ID: TC_SQL_030
-- Test Objective:
-- Verify the relationship between Film and Language.
--
-- Expected Result:
-- Each film is displayed together with its language.
-- ============================================================

SELECT
    f.title,
    l.name AS language
FROM film f
INNER JOIN language l
ON f.language_id = l.language_id;


-- ============================================================
-- Test Case ID: TC_SQL_031
-- Test Objective:
-- Verify the relationship between Customer and Payment.
--
-- Expected Result:
-- Customer names are displayed together with their payment
-- amounts.
-- ============================================================

SELECT
    c.first_name,
    c.last_name,
    p.amount
FROM customer c
INNER JOIN payment p
ON c.customer_id = p.customer_id;


-- ============================================================
-- Test Case ID: TC_SQL_032
-- Test Objective:
-- Verify the relationship between Rental and Inventory.
--
-- Expected Result:
-- Rental records are linked with inventory items.
-- ============================================================

SELECT
    r.rental_id,
    r.rental_date,
    i.inventory_id
FROM rental r
INNER JOIN inventory i
ON r.inventory_id = i.inventory_id;


-- ============================================================
-- Test Case ID: TC_SQL_033
-- Test Objective:
-- Verify the relationship between Film and Category.
--
-- Expected Result:
-- Each film is displayed together with its category.
-- ============================================================

SELECT
    f.title,
    c.name AS category
FROM film f
INNER JOIN film_category fc
ON f.film_id = fc.film_id
INNER JOIN category c
ON fc.category_id = c.category_id;


-- ============================================================
-- Test Case ID: TC_SQL_034
-- Test Objective:
-- Verify the relationship between Staff and Store.
--
-- Expected Result:
-- Each staff member is associated with the correct store.
-- ============================================================

SELECT
    s.first_name,
    s.last_name,
    st.store_id
FROM staff s
INNER JOIN store st
ON s.store_id = st.store_id;


-- ============================================================
-- Test Case ID: TC_SQL_035
-- Test Objective:
-- Verify LEFT JOIN between Customer and Payment.
--
-- Expected Result:
-- All customers are displayed, including those without
-- matching payment records.
-- ============================================================

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    p.amount
FROM customer c
LEFT JOIN payment p
ON c.customer_id = p.customer_id;


-- ============================================================
-- Test Case ID: TC_SQL_036
-- Test Objective:
-- Verify LEFT JOIN between Film and Inventory.
--
-- Expected Result:
-- All films are displayed, including films without inventory
-- records.
-- ============================================================

SELECT
    f.title,
    i.inventory_id
FROM film f
LEFT JOIN inventory i
ON f.film_id = i.film_id;


-- ============================================================
-- Test Case ID: TC_SQL_037
-- Test Objective:
-- Verify multiple JOIN operations across Customer, Address
-- and City tables.
--
-- Expected Result:
-- Each customer is displayed together with the address and city.
-- ============================================================

SELECT
    c.first_name,
    c.last_name,
    a.address,
    ci.city
FROM customer c
INNER JOIN address a
ON c.address_id = a.address_id
INNER JOIN city ci
ON a.city_id = ci.city_id;


-- ============================================================
-- Test Case ID: TC_SQL_038
-- Test Objective:
-- Verify complex JOIN across Rental, Customer and Payment.
--
-- Expected Result:
-- Rental information is correctly associated with customer
-- and payment data.
-- ============================================================

SELECT
    r.rental_id,
    c.first_name,
    c.last_name,
    p.amount
FROM rental r
INNER JOIN customer c
ON r.customer_id = c.customer_id
INNER JOIN payment p
ON r.customer_id = p.customer_id;