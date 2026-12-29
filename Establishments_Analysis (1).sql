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
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS dim_size (
    size_id INT NOT NULL AUTO_INCREMENT,
    size_band VARCHAR(20) NOT NULL,
    sort_order INT NOT NULL,
    PRIMARY KEY (size_id),
    UNIQUE KEY uq_dim_size (size_band)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS fact_establishments (
    fact_id INT NOT NULL AUTO_INCREMENT,
    `year` INT NOT NULL,
    quarter VARCHAR(30) NOT NULL,
    legal_entity_id INT NOT NULL,
    office_id INT NOT NULL,
    activity_id INT NOT NULL,
    size_id INT NOT NULL,
    establishments INT NOT NULL,
    source_file VARCHAR(100) NULL,
    PRIMARY KEY (fact_id),
    KEY idx_fact_activity (activity_id),
    KEY idx_fact_legal_entity (legal_entity_id),
    KEY idx_fact_office (office_id),
    KEY idx_fact_size (size_id),
    CONSTRAINT fk_fact_activity
        FOREIGN KEY (activity_id) REFERENCES dim_activity (activity_id),
    CONSTRAINT fk_fact_legal_entity
        FOREIGN KEY (legal_entity_id) REFERENCES dim_legal_entity (legal_entity_id),
    CONSTRAINT fk_fact_office
        FOREIGN KEY (office_id) REFERENCES dim_office (office_id),
    CONSTRAINT fk_fact_size
        FOREIGN KEY (size_id) REFERENCES dim_size (size_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS stg_establishments (
    `year` INT NULL,
    quarter VARCHAR(30) NULL,
    legal_entity VARCHAR(100) NULL,
    office VARCHAR(100) NULL,
    activity_section VARCHAR(255) NULL,
    activity_division VARCHAR(255) NULL,
    size_band VARCHAR(20) NULL,
    establishments INT NULL,
    source_file VARCHAR(100) NULL
) ENGINE=InnoDB;

-- =========================================================
-- 2. Relationship / referential integrity checks
-- Expected result for each unmatched_count: 0
-- =========================================================

SELECT
    'activity' AS relationship_name,
    COUNT(*) AS unmatched_count
FROM fact_establishments f
LEFT JOIN dim_activity d
    ON f.activity_id = d.activity_id
WHERE d.activity_id IS NULL

UNION ALL

SELECT
    'legal_entity',
    COUNT(*)
FROM fact_establishments f
LEFT JOIN dim_legal_entity d
    ON f.legal_entity_id = d.legal_entity_id
WHERE d.legal_entity_id IS NULL

UNION ALL

SELECT
    'office',
    COUNT(*)
FROM fact_establishments f
LEFT JOIN dim_office d
    ON f.office_id = d.office_id
WHERE d.office_id IS NULL

UNION ALL

SELECT
    'size',
    COUNT(*)
FROM fact_establishments f
LEFT JOIN dim_size d
    ON f.size_id = d.size_id
WHERE d.size_id IS NULL;

-- Inspect foreign keys defined on the fact table.
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME = 'fact_establishments'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY COLUMN_NAME;

-- =========================================================
-- 3. JOIN validation
-- =========================================================

SELECT
    f.`year`,
    f.quarter,
    a.activity_section,
    le.legal_entity,
    o.office,
    s.size_band,
    f.establishments
FROM fact_establishments f
JOIN dim_activity a
    ON f.activity_id = a.activity_id
JOIN dim_legal_entity le
    ON f.legal_entity_id = le.legal_entity_id
JOIN dim_office o
    ON f.office_id = o.office_id
JOIN dim_size s
    ON f.size_id = s.size_id
LIMIT 10;

-- =========================================================
-- 4. Business Activity Analysis
-- =========================================================

SELECT
    a.activity_section,
    SUM(f.establishments) AS total_establishments
FROM fact_establishments f
JOIN dim_activity a
    ON f.activity_id = a.activity_id
GROUP BY a.activity_section
ORDER BY total_establishments DESC;

-- =========================================================
-- 5. Geographical Analysis
-- =========================================================

SELECT
    o.office,
    SUM(f.establishments) AS total_establishments
FROM fact_establishments f
JOIN dim_office o
    ON f.office_id = o.office_id
GROUP BY o.office
ORDER BY total_establishments DESC;

-- =========================================================
-- 6. Establishment Size Analysis
-- =========================================================

SELECT
    s.size_band,
    SUM(f.establishments) AS total_establishments
FROM fact_establishments f
JOIN dim_size s
    ON f.size_id = s.size_id
GROUP BY s.size_id, s.size_band, s.sort_order
ORDER BY s.sort_order;

-- =========================================================
-- 7. Legal Entity Analysis
-- =========================================================

SELECT
    le.legal_entity,
    SUM(f.establishments) AS total_establishments
FROM fact_establishments f
JOIN dim_legal_entity le
    ON f.legal_entity_id = le.legal_entity_id
GROUP BY le.legal_entity
ORDER BY total_establishments DESC;
