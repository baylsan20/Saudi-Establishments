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
