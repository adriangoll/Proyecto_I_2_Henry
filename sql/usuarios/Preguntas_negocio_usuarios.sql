-- Q1: Usuarios con más órdenes
SELECT 
    o."UsuarioID",
    COUNT(o.rowid) as total_ordenes,
    ROUND(AVG(o."Total")::numeric, 2) as gasto_promedio,
    ROUND(SUM(o."Total")::numeric, 2) as gasto_total,
    MAX(o."FechaOrden") as ultima_compra
FROM ordenes o
GROUP BY o."UsuarioID"
HAVING COUNT(o.rowid) > 0
ORDER BY gasto_total DESC
LIMIT 20;


-- Q2: Usuarios con múltiples órdenes (recurrentes)
SELECT 
    o."UsuarioID",
    COUNT(o.rowid) as total_ordenes,
    ROUND(AVG(o."Total")::numeric, 2) as gasto_promedio,
    ROUND(SUM(o."Total")::numeric, 2) as gasto_total
FROM ordenes o
GROUP BY o."UsuarioID"
HAVING COUNT(o.rowid) > 1
ORDER BY total_ordenes DESC
LIMIT 30;


-- Q3: Estadísticas de usuarios
SELECT 
    COUNT(DISTINCT u.rowid) as total_usuarios,
    COUNT(DISTINCT u."Email") as emails_unicos,
    COUNT(DISTINCT u."DNI") as dnis_unicos
FROM usuarios u;


-- Q4: Usuarios por provincia (desde direcciones)
SELECT 
    d."Provincia",
    COUNT(DISTINCT d."UsuarioID") as cantidad_usuarios,
    COUNT(DISTINCT d.rowid) as direcciones_registradas
FROM direcciones_envio d
GROUP BY d."Provincia"
ORDER BY cantidad_usuarios DESC;


-- Q5: Usuarios con reseñas
SELECT 
    COUNT(DISTINCT rp."UsuarioID") as usuarios_con_resenas,
    COUNT(DISTINCT rp.rowid) as total_resenas,
    ROUND(AVG(rp."Calificacion")::numeric, 2) as calificacion_promedio
FROM resenas_productos rp;