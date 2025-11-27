{{ config(
    materialized='view',
    schema='staging'
) }}

SELECT
    "Nombre" as producto_nombre,
    "Descripcion",
    "Precio" as precio_actual,
    "Stock" as stock_actual,
    "CategoriaID" as categoria_id,
    CURRENT_TIMESTAMP as loaded_at
FROM {{ source('raw', 'productos') }}
WHERE "Precio" > 0
  AND "Nombre" IS NOT NULL
