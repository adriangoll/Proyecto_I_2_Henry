{{ config(
    materialized='view',
    schema='staging'
) }}

SELECT
    "Email",
    "Nombre",
    "Apellido",
    "DNI",
    TRIM(UPPER("Nombre")) as nombre_normalizado,
    LOWER("Email") as email_normalizado,
    CURRENT_TIMESTAMP as loaded_at
FROM {{ source('raw', 'usuarios') }}
WHERE "Email" IS NOT NULL 
  AND "Email" != ''
