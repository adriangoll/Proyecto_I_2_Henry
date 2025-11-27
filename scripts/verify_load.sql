-- Verificar que todas las tablas fueron cargadas
SELECT 
    tablename,
    (SELECT COUNT(*) FROM pg_catalog.pg_tables 
     WHERE tablename = t.tablename) as exists,
    (SELECT COUNT(*) FROM information_schema.tables 
     WHERE table_name = t.tablename) as row_count
FROM (
    VALUES 
        ('usuarios'),
        ('categorias'),
        ('productos'),
        ('ordenes'),
        ('detalle_ordenes'),
        ('direcciones_envio'),
        ('carrito'),
        ('metodos_pago'),
        ('ordenes_metodospago'),
        ('resenas_productos'),
        ('historial')
) AS t(tablename);