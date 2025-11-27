{{ config(
    materialized='table',
    schema='marts'
) }}

SELECT
    ROW_NUMBER() OVER (ORDER BY do.orden_id) as sales_id,
    dc.cliente_sk,
    dp.producto_sk,
    df.fecha_sk,
    do.orden_id,
    do.cantidad,
    do.precio_unitario,
    do.monto_linea
FROM {{ ref('stg_detalle_ordenes') }} do
LEFT JOIN {{ ref('dim_cliente') }} dc ON do.usuario_id = dc.cliente_id
LEFT JOIN {{ ref('dim_producto') }} dp ON do.producto_id = dp.producto_id
LEFT JOIN {{ ref('dim_fecha') }} df ON do.fecha_orden::DATE = df.fecha