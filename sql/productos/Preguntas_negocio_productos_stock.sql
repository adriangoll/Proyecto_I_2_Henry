-- Q1: Productos con alto stock
SELECT 
    p."Nombre",
    p."Stock" as unidades_en_stock,
    p."Precio",
    ROUND((p."Stock" * p."Precio")::numeric, 2) as valor_stock
FROM productos p
WHERE p."Stock" > 0
ORDER BY p."Stock" DESC
LIMIT 20;


-- Q2: Productos sin stock o bajo stock
SELECT 
    COUNT(*) as productos_sin_stock,
    ROUND((COUNT(*) * 100.0 / (SELECT COUNT(*) FROM productos))::numeric, 2) as porcentaje
FROM productos p
WHERE p."Stock" <= 0;


-- Q3: Productos mejor calificados
SELECT 
    p."Nombre",
    COUNT(*) as cantidad_resenas,
    ROUND(AVG(rp."Calificacion")::numeric, 2) as calificacion_promedio
FROM productos p
LEFT JOIN resenas_productos rp ON p."Nombre" = rp."ProductoID"::text
GROUP BY p."Nombre"
HAVING COUNT(*) > 0
ORDER BY calificacion_promedio DESC
LIMIT 20;


-- Q4: Productos con más reseñas
SELECT 
    p."Nombre",
    COUNT(*) as cantidad_resenas,
    ROUND(AVG(rp."Calificacion")::numeric, 2) as calificacion_promedio,
    COUNT(DISTINCT rp."UsuarioID") as usuarios_unicos
FROM productos p
LEFT JOIN resenas_productos rp ON p."Nombre" = rp."ProductoID"::text
GROUP BY p."Nombre"
ORDER BY cantidad_resenas DESC
LIMIT 20;


-- Q5: Ingresos por categoría
SELECT 
    p."CategoriaID",
    COUNT(*) as productos_activos,
    COUNT(DISTINCT dord."OrdenID") as ordenes,
    SUM(dord."Cantidad") as unidades_vendidas,
    ROUND(SUM(dord."Cantidad" * dord."PrecioUnitario")::numeric, 2) as valor_total_vendido
FROM productos p
LEFT JOIN detalle_ordenes dord ON p."Nombre" = dord."ProductoID"::text
GROUP BY p."CategoriaID"
ORDER BY valor_total_vendido DESC;