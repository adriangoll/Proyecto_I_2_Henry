{{ config(
    materialized='table',
    schema='marts'
) }}

SELECT
    ROW_NUMBER() OVER (ORDER BY producto_nombre) as producto_sk,
    ROW_NUMBER() OVER (ORDER BY producto_nombre) as producto_id,
    producto_nombre,
    "Descripcion",
    precio_actual,
    stock_actual,
    categoria_id,
    CURRENT_DATE as fecha_inicio_vigencia,
    NULL::DATE as fecha_fin_vigencia,
    TRUE as es_vigente
FROM {{ ref('stg_productos') }}