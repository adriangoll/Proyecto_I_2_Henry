# 🎯 DECISIONES DE DISEÑO - AVANCE 2

---

## 1. SCD Tipo 2 para DIM_CLIENTE

**Decisión:** Versionar clientes con histórico completo

**Alternativa rechazada:** SCD Tipo 1 (sobreescribir datos)

**Justificación:**
- Clientes cambian email, teléfono, dirección
- Reportes históricos necesitan "quién era" en cada compra
- Auditoría: rastrear cambios en el tiempo

**Implementación:**
- `fecha_inicio_vigencia`, `fecha_fin_vigencia`, `es_vigente`
- Crear fila nueva cuando email/dirección cambia
- Fact tables usan surrogate key que apunta a versión vigente

---

## 2. SCD Tipo 2 para DIM_PRODUCTO

**Decisión:** Versionar productos por cambios de precio

**Alternativa rechazada:** SCD Tipo 1

**Justificación:**
- Precios cambian frecuentemente
- Análisis de margen histórico requiere precio correcto
- Reportes: "¿Cuánto costaba en marzo?"

**Implementación:** Similar a DIM_CLIENTE

---

## 3. Surrogate Keys vs Natural Keys

**Decisión:** Usar surrogate keys (auto-increment)

**Alternativa rechazada:** Natural keys (DNI, email, código producto)

**Ventajas:**
- Performance mejor en joins
- Flexibilidad para SCDs
- Independencia de cambios en negocio
- Estabilidad en fact tables

**Desventaja:** Necesita join adicional si se requiere mostrar clave natural

---

## 4. Granularidad de FACT_SALES

**Decisión:** Línea de detalle (producto en orden)

**Alternativa rechazada:** Agregado por orden

**Ventaja:** Máxima flexibilidad analítica
- Calcular margen por producto
- Filtrar por categoría
- Agrupar por cliente + producto

**Desventaja:** Más filas (~15k vs ~5k)

---

## 5. Dimensión FECHA Pre-generada

**Decisión:** Crear tabla seed con fechas 2024-2026

**Alternativa rechazada:** Generar dinámicamente

**Ventaja:**
- Mejor performance
- Atributos predefinidos (feriados, semanas)
- Consistencia garantizada

---

## 6. No Denormalizar FACT_SALES

**Decisión:** Mantener referencias a dimensiones, sin copiar atributos

**Alternativa rechazada:** Copiar nombre_cliente, nombre_producto en fact

**Ventaja:** 
- Histórico correcto con SCDs
- Si cliente cambia nombre, fact refleja versión correcta
- Menor tamaño de tabla

---

## 7. Tres Tablas de Hechos Separadas

**Decisión:** FACT_SALES, FACT_PAYMENTS, FACT_REVIEWS por separado

**Alternativa rechazada:** Una sola tabla "universal"

**Ventaja:**
- Cada una con su granularidad correcta
- Queries más simples
- No hay nulos innecesarios

---

## Resumen

| Decisión | Opción | Razón |
|----------|--------|-------|
| DIM_CLIENTE | SCD Tipo 2 | Auditoría + histórico |
| DIM_PRODUCTO | SCD Tipo 2 | Margen histórico correcto |
| Surrogate Keys | Sí | Performance + flexibilidad |
| Granularidad | Línea detalle | Máxima flexibilidad |
| FECHA | Seed | Performance |
| Denormalización | Mínima | SCDs + histórico |
| Hechos múltiples | Sí | Claridad + eficiencia |

**Status:** ✅ Aprobado para implementación