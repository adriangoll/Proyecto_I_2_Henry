{{ config(
    materialized='table',
    schema='marts'
) }}

SELECT
    (year::TEXT || LPAD(month::TEXT, 2, '0') || LPAD(day::TEXT, 2, '0'))::INT as fecha_sk,
    fecha,
    EXTRACT(YEAR FROM fecha)::INT as year,
    EXTRACT(MONTH FROM fecha)::INT as month,
    EXTRACT(DAY FROM fecha)::INT as day,
    EXTRACT(QUARTER FROM fecha)::INT as quarter,
    EXTRACT(DOW FROM fecha)::INT as day_of_week,
    TO_CHAR(fecha, 'Month') as month_name,
    TO_CHAR(fecha, 'Day') as day_name,
    EXTRACT(DOW FROM fecha) IN (0, 6) as is_weekend
FROM (
    SELECT GENERATE_SERIES('2024-01-01'::DATE, '2026-12-31'::DATE, INTERVAL '1 day')::DATE as fecha
) dates