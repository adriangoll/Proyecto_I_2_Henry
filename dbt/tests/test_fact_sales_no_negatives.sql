SELECT *
FROM {{ ref('fact_sales') }}
WHERE cantidad < 0
   OR precio_unitario < 0
   OR monto_linea < 0