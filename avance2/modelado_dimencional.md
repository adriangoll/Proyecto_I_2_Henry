# 📊 AVANCE 2: MODELADO DIMENSIONAL

**Estado:** Completado | **Metodología:** Kimball | **Fecha:** Noviembre 2025

---

## 📋 Tabla de Contenidos

1. [Análisis de Preguntas de Negocio](#análisis-de-preguntas-de-negocio)
2. [Hechos Identificados](#hechos-identificados)
3. [Dimensiones Identificadas](#dimensiones-identificadas)
4. [Slowly Changing Dimensions](#slowly-changing-dimensions)
5. [Diagrama Dimensional](#diagrama-dimensional)
6. [Decisiones de Diseño](#decisiones-de-diseño)
7. [Próximos Pasos](#próximos-pasos)

---

## Análisis de Preguntas de Negocio

### VENTAS (5 preguntas)
1. ¿Productos más vendidos por volumen? → **FACT_SALES** + **DIM_PRODUCTO**
2. ¿Ticket promedio por orden? → **FACT_SALES** + **DIM_ORDEN**
3. ¿Categorías con más productos? → **DIM_PRODUCTO** + **DIM_CATEGORIA**
4. ¿Día con más ventas? → **FACT_SALES** + **DIM_FECHA**
5. ¿Variación mensual? → **FACT_SALES** + **DIM_FECHA** (groupby mes)

### PAGOS (5 preguntas)
6. ¿Métodos más utilizados? → **FACT_PAYMENTS** + **DIM_METODO_PAGO**
7. ¿Monto promedio? → **FACT_PAYMENTS** + **DIM_METODO_PAGO**
8. ¿Órdenes multipago? → **FACT_PAYMENTS** + **DIM_ORDEN**
9. ¿Pagos fallidos? → **FACT_PAYMENTS** + **DIM_ESTADO_PAGO**
10. ¿Recaudación mensual? → **FACT_PAYMENTS** + **DIM_FECHA**

### USUARIOS (5 preguntas)
11. ¿Registros por mes? → **DIM_CLIENTE** + **DIM_FECHA**
12. ¿Usuarios recurrentes? → **FACT_SALES** + **DIM_CLIENTE**
13. ¿Sin compras? → **DIM_CLIENTE** (left join FACT_SALES)
14. ¿Top spenders? → **FACT_SALES** + **DIM_CLIENTE**
15. ¿Con reseñas? → **FACT_REVIEWS** + **DIM_CLIENTE**

### PRODUCTOS (5 preguntas)
16. ¿Alto stock, bajas ventas? → **DIM_PRODUCTO** + **FACT_SALES**
17. ¿Sin stock? → **DIM_PRODUCTO** (filter stock <= 0)
18. ¿Peor calificados? → **FACT_REVIEWS** + **DIM_PRODUCTO**
19. ¿Más reseñas? → **FACT_REVIEWS** (count)
20. ¿Valor por categoría? → **FACT_SALES** + **DIM_CATEGORIA**

---

## Hechos Identificados

### 🎯 FACT_SALES

**Propósito:** Registrar cada línea de producto vendido en una orden

**Granularidad:** Una fila por línea de detalle (producto en una orden)

**Medidas (aditivas):**
- `cantidad_vendida` (SUM)
- `precio_unitario` (average only)
- `monto_linea` = cantidad × precio (SUM)
- `descuento` (SUM)
- `margen_bruto` (SUM)

**Dimensiones:**
- `dim_cliente_id` (quién compró)
- `dim_producto_id` (qué se vendió)
- `dim_fecha_orden_id` (cuándo)
- `dim_orden_id` (en qué orden)
- `dim_categoria_id` (categoría del producto)

**Origen:** `detalle_ordenes` + `ordenes` + `productos`

**Registros esperados:** ~15,000

---

### 💳 FACT_PAYMENTS

**Propósito:** Registrar cada transacción de pago

**Granularidad:** Una fila por pago

**Medidas (aditivas):**
- `monto_pagado` (SUM)
- `cantidad_pagos` (COUNT)

**Dimensiones:**
- `dim_metodo_pago_id`
- `dim_fecha_pago_id`
- `dim_orden_id`
- `dim_estado_pago_id`

**Origen:** `historial_pagos`

**Registros esperados:** ~6,000

---

### ⭐ FACT_REVIEWS

**Propósito:** Registrar reseñas y calificaciones

**Granularidad:** Una fila por reseña

**Medidas (aditivas):**
- `calificacion` (average only)
- `cantidad_resenas` (COUNT)

**Dimensiones:**
- `dim_producto_id`
- `dim_cliente_id`
- `dim_fecha_resena_id`
- `dim_categoria_id`

**Origen:** `resenas_productos`

**Registros esperados:** ~3,000

---

## Dimensiones Identificadas

### 👥 DIM_CLIENTE

| Campo | Tipo | Descripción |
|-------|------|-------------|
| cliente_sk | INT PK | Surrogate key |
| cliente_id | INT | Business key (de usuarios) |
| nombre | VARCHAR | Nombre cliente |
| apellido | VARCHAR | Apellido cliente |
| email | VARCHAR | Email (puede cambiar) |
| dni | VARCHAR | DNI |
| provincia | VARCHAR | Provincia |
| pais | VARCHAR | País |
| fecha_registro | DATE | Cuándo se registró |
| fecha_inicio_vigencia | DATE | Cuándo entra esta versión |
| fecha_fin_vigencia | DATE | Cuándo termina (NULL=actual) |
| es_vigente | BOOLEAN | ¿Es versión actual? |

**SCD:** Tipo 2 (versionar por cambios de email, dirección, etc)

---

### 📦 DIM_PRODUCTO

| Campo | Tipo | Descripción |
|-------|------|-------------|
| producto_sk | INT PK | Surrogate key |
| producto_id | INT | Business key |
| nombre | VARCHAR | Nombre producto |
| descripcion | VARCHAR | Descripción |
| precio | DECIMAL | Precio (puede cambiar) |
| categoria_id | INT | FK a categoría |
| stock | INT | Stock actual |
| fecha_inicio_vigencia | DATE | Versión válida desde |
| fecha_fin_vigencia | DATE | Versión válida hasta |
| es_vigente | BOOLEAN | ¿Es actual? |

**SCD:** Tipo 2 (versionar por cambios de precio)

---

### 📅 DIM_FECHA

| Campo | Tipo | Descripción |
|-------|------|-------------|
| fecha_sk | INT PK | Surrogate key (YYYYMMDD) |
| fecha | DATE | Fecha real |
| year | INT | Año |
| month | INT | Mes (1-12) |
| day | INT | Día (1-31) |
| quarter | INT | Trimestre (1-4) |
| day_of_week | INT | Día semana (0-6) |
| month_name | VARCHAR | Nombre mes |
| day_name | VARCHAR | Nombre día |
| is_weekend | BOOLEAN | ¿Es fin de semana? |
| is_holiday | BOOLEAN | ¿Es feriado? |

**SCD:** Tipo 1 (nunca cambia)

---

### 💳 DIM_METODO_PAGO

| Campo | Tipo | Descripción |
|-------|------|-------------|
| metodo_pago_sk | INT PK | Surrogate key |
| metodo_pago_id | INT | Business key |
| nombre | VARCHAR | Tarjeta, PayPal, etc |
| descripcion | VARCHAR | Descripción |
| activo | BOOLEAN | ¿Todavía en uso? |

**SCD:** Tipo 1

---

### 📂 DIM_CATEGORIA

| Campo | Tipo | Descripción |
|-------|------|-------------|
| categoria_sk | INT PK | Surrogate key |
| categoria_id | INT | Business key |
| nombre | VARCHAR | Electrónica, Moda, etc |
| descripcion | VARCHAR | Descripción |

**SCD:** Tipo 1

---

### ✅ DIM_ESTADO_PAGO

| Campo | Tipo | Descripción |
|-------|------|-------------|
| estado_pago_sk | INT PK | Surrogate key |
| estado_pago | VARCHAR | Pagado, Fallido, Procesando |
| descripcion | VARCHAR | Descripción |

**SCD:** Tipo 1

---

### 📋 DIM_ORDEN

| Campo | Tipo | Descripción |
|-------|------|-------------|
| orden_sk | INT PK | Surrogate key |
| orden_id | INT | Business key |
| estado | VARCHAR | Pendiente, Enviado, etc |
| monto_total | DECIMAL | Monto de la orden |

**SCD:** Tipo 1

---

## Slowly Changing Dimensions

### DIM_CLIENTE: SCD Tipo 2 ✓

**¿Por qué?**
- Clientes cambian email, teléfono, dirección
- Necesitamos saber "quién era este cliente" en cada compra histórica
- Auditoría: qué información teníamos en junio vs. noviembre

**Implementación:**
```sql
-- Crear tabla con versionado
CREATE TABLE dim_cliente (
  cliente_sk SERIAL PRIMARY KEY,
  cliente_id INT,
  email VARCHAR,
  fecha_inicio_vigencia DATE,
  fecha_fin_vigencia DATE,
  es_vigente BOOLEAN
);

-- Cuando email cambia: INSERT nueva fila, UPDATE anterior
UPDATE dim_cliente SET 
  fecha_fin_vigencia = TODAY() - INTERVAL 1 day,
  es_vigente = FALSE
WHERE cliente_id = 123 AND es_vigente = TRUE;

INSERT INTO dim_cliente VALUES (
  cliente_sk=NULL, -- auto-increment
  cliente_id=123,
  email='nuevo@email.com',
  fecha_inicio_vigencia=TODAY(),
  fecha_fin_vigencia=NULL,
  es_vigente=TRUE
);
```

---

### DIM_PRODUCTO: SCD Tipo 2 ✓

**¿Por qué?**
- Precios cambian frecuentemente
- El margen calculado debe usar precio histórico correcto
- Auditoría: cuánto costaba realmente en marzo

**Implementación:** Similar a DIM_CLIENTE

---

### Otras dimensiones: SCD Tipo 1

DIM_FECHA, DIM_METODO_PAGO, DIM_CATEGORIA, DIM_ESTADO_PAGO son relativamente estables.

**Sobreescribir es seguro:**
```sql
UPDATE dim_categoria SET descripcion = 'Nueva descripción'
WHERE categoria_id = 5;
```

---

## Diagrama Dimensional

### Star Schema - FACT_SALES

```
                    DIM_CLIENTE
                    (pk: cliente_sk)
                         ▲
                         │
                         │ fk_cliente
                         │
        DIM_CATEGORIA ◄─────────► FACT_SALES ◄───────► DIM_FECHA
        (pk: cat_sk)      │     (grain: línea)    (pk: fecha_sk)
             ▲            │       - cantidad
             │            │       - monto
        ┌────┴────┐       │
        │          │       │
    DIM_PRODUCTO   └───────┴──────── DIM_ORDEN
    (pk: prod_sk)                  (pk: orden_sk)
        ▲
        │ fk_producto
        │
```

### Star Schema - FACT_PAYMENTS

```
        DIM_METODO_PAGO ◄─────────► FACT_PAYMENTS ◄───────► DIM_FECHA
        (pk: metodo_sk)        │      (grain: pago)    (pk: fecha_sk)
                                │
                                │ fk_estado
                                │
                        DIM_ESTADO_PAGO
                        (pk: estado_sk)
                                ▲
                                │
                        DIM_ORDEN (fk_orden)
                        (pk: orden_sk)
```

---

## Decisiones de Diseño

| Decisión | Opción Elegida | Alternativa | Razón |
|----------|---|---|---|
| **Surrogate Keys** | Sí (auto-increment) | Natural keys | Performance en joins, flexibilidad para SCDs |
| **Granularidad FACT_SALES** | Línea de detalle | Agregado por orden | Máxima flexibilidad analítica |
| **SCD para CLIENTE** | Tipo 2 | Tipo 1 | Auditoría y análisis histórico |
| **SCD para PRODUCTO** | Tipo 2 | Tipo 1 | Margen histórico correcto |
| **SCD para FECHA** | Tipo 1 | N/A | Las fechas nunca cambian |
| **Denormalización** | Minimal | Maximal | Balance entre performance y flexibilidad |

---

## Próximos Pasos

### Avance 3: DBT Transformaciones

1. **Crear modelos staging:**
   - stg_usuarios.sql
   - stg_productos.sql
   - stg_ordenes.sql
   - stg_pagos.sql
   - stg_resenas.sql

2. **Crear tablas dimensionales (marts):**
   - mart_dim_cliente.sql (con SCD Tipo 2)
   - mart_dim_producto.sql (con SCD Tipo 2)
   - mart_dim_fecha.sql
   - mart_dim_metodo_pago.sql

3. **Crear tablas de hechos (marts):**
   - mart_fact_sales.sql
   - mart_fact_payments.sql
   - mart_fact_reviews.sql

4. **Validaciones con tests:**
   - No hay nulos en PKs
   - FK referencial correcta
   - Granularidad correcta

5. **Queries finales para analistas:**
   - Top 10 productos
   - Ticket promedio
   - Usuarios recurrentes
   - etc.

---

**Elaborado por:** Marcelo Adrian Sosa 
**Revisado:** Avance 2 completado  
**Siguiente:** Avance 3 - Implementación con DBT