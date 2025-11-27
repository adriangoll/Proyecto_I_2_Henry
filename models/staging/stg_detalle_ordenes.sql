{{ config(
    materialized='view',
    schema='staging'
) }}

SELECT
    "OrdenID" as orden_id,
    "ProductoID" as producto_id,
    "Cantidad" as cantidad,
    "PrecioUnitario" as precio_unitario,
    ("Cantidad" * "PrecioUnitario") as monto_linea,
    CURRENT_TIMESTAMP as loaded_at
FROM {{ source('raw', 'detalle_ordenes') }}
WHERE "Cantidad" > 0
  AND "PrecioUnitario" > 0