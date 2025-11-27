{{ config(
    materialized='table',
    schema='marts'
) }}

SELECT
    ROW_NUMBER() OVER (ORDER BY "Email") as cliente_sk,
    "Email" as cliente_id,
    "Nombre",
    "Apellido",
    LOWER("Email") as email,
    CURRENT_DATE as fecha_inicio_vigencia,
    NULL::DATE as fecha_fin_vigencia,
    TRUE as es_vigente
FROM {{ ref('stg_usuarios') }}
