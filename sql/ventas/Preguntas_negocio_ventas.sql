-- Q1: Productos más vendidos por volumen
SELECT 
    p."Nombre" as producto,
    SUM(do."Cantidad") as cantidad_vendida,
    COUNT(DISTINCT do."OrdenID") as ordenes_count,
    ROUND(SUM(do."Cantidad" * do."PrecioUnitario")::numeric, 2) as ingresos_totales,
    ROUND(AVG(do."PrecioUnitario")::numeric, 2) as precio_promedio
FROM detalle_ordenes do
LEFT JOIN productos p ON do."ProductoID" = p.rowid
GROUP BY p."Nombre"
ORDER BY cantidad_vendida DESC
LIMIT 20;


-- Q2: Ticket promedio por orden
SELECT 
    ROUND(AVG("Total")::numeric, 2) as ticket_promedio,
    ROUND(STDDEV("Total")::numeric, 2) as desviacion_estandar,
    MIN("Total") as ticket_minimo,
    MAX("Total") as ticket_maximo,
    COUNT(*) as total_ordenes,
    COUNT(CASE WHEN "Total" > 0 THEN 1 END) as ordenes_validas
FROM ordenes;


-- Q3: Órdenes por estado
SELECT 
    "Estado" as estado_orden,
    COUNT(*) as cantidad_ordenes,
    ROUND(AVG("Total")::numeric, 2) as ticket_promedio,
    ROUND(SUM("Total")::numeric, 2) as ingresos_totales,
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ordenes))::numeric, 2) as porcentaje
FROM ordenes
GROUP BY "Estado"
ORDER BY cantidad_ordenes DESC;


-- Q4: Día de la semana con más ventas
SELECT 
    CASE EXTRACT(DOW FROM "FechaOrden")
        WHEN 0 THEN 'Domingo'
        WHEN 1 THEN 'Lunes'
        WHEN 2 THEN 'Martes'
        WHEN 3 THEN 'Miércoles'
        WHEN 4 THEN 'Jueves'
        WHEN 5 THEN 'Viernes'
        WHEN 6 THEN 'Sábado'
    END as dia_semana,
    EXTRACT(DOW FROM "FechaOrden")::int as dia_numero,
    COUNT(*) as cantidad_ordenes,
    ROUND(AVG("Total")::numeric, 2) as ticket_promedio,
    ROUND(SUM("Total")::numeric, 2) as ingresos_totales
FROM ordenes
GROUP BY EXTRACT(DOW FROM "FechaOrden")
ORDER BY dia_numero;


-- Q5: Variación mensual de órdenes
SELECT 
    DATE_TRUNC('month', "FechaOrden")::date as mes,
    COUNT(*) as cantidad_ordenes,
    ROUND(AVG("Total")::numeric, 2) as ticket_promedio,
    ROUND(SUM("Total")::numeric, 2) as ingresos_totales,
    ROUND((COUNT(*) * 100.0 / SUM(COUNT(*)) OVER())::numeric, 2) as porcentaje_total
FROM ordenes
GROUP BY DATE_TRUNC('month', "FechaOrden")
ORDER BY mes DESC;