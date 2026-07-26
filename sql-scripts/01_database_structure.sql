-- ============================================================
-- Project Name:
-- SQL Database Validation
--
-- Module:
-- Database Testing
--
-- Script:
-- 01_database_structure.sql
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
-- This script verifies the database structure before executing
-- functional database validation.
-- ============================================================


-- ============================================================
-- Test Case ID: TC_SQL_001
-- Test Objective:
-- Verify that the Sakila database exists.
--
-- Expected Result:
-- The Sakila database is listed among available databases.
-- ============================================================

SHOW DATABASES;


-- ============================================================
-- Test Case ID: TC_SQL_002
-- Test Objective:
-- Select the Sakila database.
--
-- Expected Result:
-- The Sakila database becomes the active database.
-- ============================================================

USE sakila;


-- ============================================================
-- Test Case ID: TC_SQL_003
-- Test Objective:
-- Verify that all required tables exist.
--
-- Expected Result:
-- All Sakila tables are displayed.
-- ============================================================

SHOW TABLES;


-- ============================================================
-- Test Case ID: TC_SQL_004
-- Test Objective:
-- Verify the structure of the ACTOR table.
--
-- Expected Result:
-- All columns are displayed with correct data types.
-- ============================================================

DESCRIBE actor;


-- ============================================================
-- Test Case ID: TC_SQL_005
-- Test Objective:
-- Verify the structure of the CUSTOMER table.
--
-- Expected Result:
-- Customer table structure is displayed correctly.
-- ============================================================

DESCRIBE customer;


-- ============================================================
-- Test Case ID: TC_SQL_006
-- Test Objective:
-- Verify the structure of the FILM table.
--
-- Expected Result:
-- Film table structure is displayed correctly.
-- ============================================================

DESCRIBE film;


-- ============================================================
-- Test Case ID: TC_SQL_007
-- Test Objective:
-- Verify the structure of the PAYMENT table.
--
-- Expected Result:
-- Payment table structure is displayed correctly.
-- ============================================================

DESCRIBE payment;


-- ============================================================
-- Test Case ID: TC_SQL_008
-- Test Objective:
-- Verify the structure of the RENTAL table.
--
-- Expected Result:
-- Rental table structure is displayed correctly.
-- ============================================================

DESCRIBE rental;