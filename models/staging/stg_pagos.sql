{{ config(
    materialized='view',
    schema='staging'
) }}

SELECT
    "OrdenID" as orden_id,
    "MetodoPagoID" as metodo_pago_id,
    "Monto" as monto,
    "EstadoPago" as estado_pago,
    "FechaPago"::TIMESTAMP as fecha_pago,
    CURRENT_TIMESTAMP as loaded_at
FROM {{ source('raw', 'historial_pagos') }}
WHERE "Monto" > 0