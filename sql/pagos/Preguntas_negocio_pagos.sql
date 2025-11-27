-- ============================================================================
-- PAGOS Y TRANSACCIONES: Preguntas de Negocio
-- ============================================================================

-- Q1: Métodos de pago más utilizados
SELECT 
    hp."MetodoPagoID",
    COUNT(*) as transacciones,
    ROUND(AVG(hp."Monto")::numeric, 2) as monto_promedio,
    ROUND(SUM(hp."Monto")::numeric, 2) as monto_total,
    COUNT(CASE WHEN hp."EstadoPago" = 'Pagado' THEN 1 END) as pagos_exitosos,
    COUNT(CASE WHEN hp."EstadoPago" = 'Fallido' THEN 1 END) as pagos_fallidos
FROM historial_pagos hp
GROUP BY hp."MetodoPagoID"
ORDER BY transacciones DESC;

-- Q2: Estados de pago
SELECT 
    "EstadoPago" as estado,
    COUNT(*) as cantidad_pagos,
    ROUND(SUM("Monto")::numeric, 2) as monto_total,
    ROUND(AVG("Monto")::numeric, 2) as monto_promedio
FROM historial_pagos
GROUP BY "EstadoPago"
ORDER BY cantidad_pagos DESC;

-- Q3: Monto total recaudado por mes
SELECT 
    DATE_TRUNC('month', "FechaPago"::timestamp)::date as mes,
    COUNT(*) as transacciones,
    ROUND(SUM("Monto")::numeric, 2) as monto_recaudado,
    ROUND(AVG("Monto")::numeric, 2) as monto_promedio,
    COUNT(CASE WHEN "EstadoPago" = 'Pagado' THEN 1 END) as pagos_exitosos,
    COUNT(CASE WHEN "EstadoPago" = 'Fallido' THEN 1 END) as pagos_fallidos
FROM historial_pagos
WHERE "FechaPago"::timestamp IS NOT NULL
GROUP BY DATE_TRUNC('month', "FechaPago"::timestamp)
ORDER BY mes DESC;

-- Q4: Órdenes con múltiples métodos de pago
SELECT 
    "OrdenID",
    COUNT(DISTINCT "MetodoPagoID") as cantidad_metodos,
    ROUND(SUM("Monto")::numeric, 2) as total_pagado
FROM historial_pagos
GROUP BY "OrdenID"
HAVING COUNT(DISTINCT "MetodoPagoID") > 1
ORDER BY cantidad_metodos DESC
LIMIT 20;

-- Q5: Resumen general de pagos
SELECT 
    COUNT(*) as total_pagos,
    ROUND(SUM("Monto")::numeric, 2) as monto_total,
    ROUND(AVG("Monto")::numeric, 2) as monto_promedio,
    MIN("Monto") as monto_minimo,
    MAX("Monto") as monto_maximo
FROM historial_pagos;