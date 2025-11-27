SELECT *
FROM {{ ref('dim_cliente') }}
WHERE cliente_sk IS NULL