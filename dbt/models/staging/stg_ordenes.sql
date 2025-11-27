{{ config(
    materialized='view',
    schema='staging'
) }}

SELECT
    "UsuarioID" as usuario_id,
    "FechaOrden"::TIMESTAMP as fecha_orden,
    "Total" as monto_total,
    "Estado" as estado_orden,
    CURRENT_TIMESTAMP as loaded_at
FROM {{ source('raw', 'ordenes') }}
WHERE "Total" > 0