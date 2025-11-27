SELECT 'usuarios' as tabla, COUNT(*) as registros FROM usuarios
UNION ALL
SELECT 'categorias', COUNT(*) FROM categorias
UNION ALL
SELECT 'productos', COUNT(*) FROM productos
UNION ALL
SELECT 'ordenes', COUNT(*) FROM ordenes
UNION ALL
SELECT 'detalle_ordenes', COUNT(*) FROM detalle_ordenes
UNION ALL
SELECT 'direcciones_envio', COUNT(*) FROM direcciones_envio
UNION ALL
SELECT 'carrito', COUNT(*) FROM carrito
UNION ALL
SELECT 'metodos_pago', COUNT(*) FROM metodos_pago
UNION ALL
SELECT 'ordenes_metodospago', COUNT(*) FROM ordenes_metodospago
UNION ALL
SELECT 'resenas_productos', COUNT(*) FROM resenas_productos
UNION ALL
SELECT 'historial_pagos', COUNT(*) FROM historial_pagos
ORDER BY tabla;