-- Saudi Establishments Data Analysis
-- Database: establishments_dw
-- Reporting period: Q2 2024
--
-- This script is a reproducible project reference.
-- Review the CREATE TABLE statements against your existing database before running them.
-- The script does not insert or delete dataset records.

CREATE DATABASE IF NOT EXISTS establishments_dw;
USE establishments_dw;

-- =========================================================
-- 1. Table definitions
-- =========================================================

CREATE TABLE IF NOT EXISTS dim_activity (
    activity_id INT NOT NULL AUTO_INCREMENT,
    activity_section VARCHAR(255) NOT NULL,
    activity_division VARCHAR(255) NOT NULL,
    PRIMARY KEY (activity_id),
    KEY idx_dim_activity_section (activity_section)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS dim_legal_entity (
    legal_entity_id INT NOT NULL AUTO_INCREMENT,
    legal_entity VARCHAR(100) NOT NULL,
    PRIMARY KEY (legal_entity_id),
    UNIQUE KEY uq_dim_legal_entity (legal_entity)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS dim_office (
    office_id INT NOT NULL AUTO_INCREMENT,
    office VARCHAR(100) NOT NULL,
    PRIMARY KEY (office_id),
    UNIQUE KEY uq_dim_office (office)
