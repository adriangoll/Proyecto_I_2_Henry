{{ config(
    materialized='table',
    schema='marts'
) }}

SELECT
    ROW_NUMBER() OVER (ORDER BY orden_id) as payment_id,
    orden_id,
    metodo_pago_id,
    monto,
    estado_pago,
    fecha_pago
FROM {{ ref('stg_pagos') }}