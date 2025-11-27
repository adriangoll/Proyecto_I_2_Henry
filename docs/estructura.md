# 📊 ESTRUCTURA DEL PROYECTO - DATA WAREHOUSE ECOMMERCE

## Árbol de Carpetas - Avance 1

```
ecommerce-dw/
│
├── README.md                          # Documentación principal
├── .gitignore                         # Archivos a ignorar
├── docker-compose.yml                 # Configuración Docker
│
├── data/                              # Datos fuente (CSV)
│   ├── usuarios.csv
│   ├── categorias.csv
│   ├── productos.csv
│   ├── ordenes.csv
│   ├── detalle_ordenes.csv
│   ├── direcciones_envio.csv
│   ├── carrito.csv
│   ├── metodos_pago.csv
│   ├── ordenes_metodospago.csv
│   ├── resenas_productos.csv
│   └── historial.csv
│
├── scripts/
│   ├── init.sql                       # Script inicial para PostgreSQL
│   ├── 01_crear_tablas_raw.sql        # Creación de tablas staging
│   ├── 02_validaciones.sql            # Validaciones de calidad
│   └── 03_integridad_referencial.sql  # Constraints y FK
│
├── notebooks/
│   ├── Avance_1_Exploracion_Carga_Datos.ipynb
│   ├── Avance_2_Modelado_Dimensional.ipynb      # (Próximo)
│   └── Avance_3_Transformaciones_DBT.ipynb      # (Próximo)
│
├── python/
│   ├── requirements.txt                # Dependencias Python
│   ├── config.py                       # Configuración general
│   ├── database.py                     # Conexión ORM SQLAlchemy
│   └── data_loader.py                  # Funciones de carga
│
├── dbt/                                # (Próximo avance)
│   ├── dbt_project.yml
│   ├── profiles.yml
│   ├── models/
│   │   ├── staging/
│   │   ├── intermediate/
│   │   └── marts/
│   └── tests/
│
├── sql/                                # Queries de análisis
│   ├── ventas/
│   ├── usuarios/
│   ├── productos/
│   └── pagos/
│
└── docs/
    ├── AVANCE_1_REPORTE.md             # Reporte de hallazgos
    ├── DICCIONARIO_DATOS.md            # Diccionario de datos
    └── DIAGRAMA_ENTIDADES.md           # ER Diagram
```

---

## 📋 Especificación de Archivos Clave - Avance 1

### 1. **docker-compose.yml**
- **Propósito**: Orquestar servicios (PostgreSQL + PgAdmin)
- **Configuraciones**:
  - PostgreSQL 15 (Alpine para menor footprint)
  - Volumen persistente: `postgres_data`
  - Red personalizada: `ecommerce_network`
  - Health checks activados
  - PgAdmin para GUI de base de datos (puerto 5050)

### 2. **Avance_1_Exploracion_Carga_Datos.ipynb**
- **Secciones principales**:
  1. Setup y configuración inicial
  2. Carga de archivos CSV y creación de tablas
  3. Exploración inicial - Estructura de datos
  4. Análisis de calidad de datos
  5. Detección de problemas y anomalías
  6. Análisis de integridad referencial
  7. Análisis temporal
  8. Preguntas de negocio - Consultas exploratorias

### 3. **scripts/init.sql**
- Script que se ejecuta automáticamente en el contenedor
- Crea extensiones necesarias
- Define esquema base

### 4. **python/requirements.txt**
- Versiones de todas las librerías necesarias
- Reutilizable en futuras fases

### 5. **data/**
- Almacenamiento de archivos CSV originales
- Formato: `.csv` con encoding UTF-8

---

## 🔧 Tablas Creadas en la BD - Avance 1

| Tabla | Descripción | Registros (Est.) | Estado |
|-------|-------------|------------------|--------|
| usuarios | Registro de clientes | N | ✓ |
| categorias | Catálogo de categorías | N | ✓ |
| productos | Catálogo de productos | N | ✓ |
| ordenes | Órdenes de compra | N | ✓ |
| detalle_ordenes | Líneas de cada orden | N | ✓ |
| direcciones_envio | Datos de envío | N | ✓ |
| carrito | Productos en carritos (activos/abandonados) | N | ✓ |
| metodos_pago | Catálogo de métodos | N | ✓ |
| ordenes_metodospago | Relación de pagos por orden | N | ✓ |
| resenas_productos | Calificaciones y comentarios | N | ✓ |
| historial | Log de eventos de usuarios | N | ✓ |

**Nota**: Todas están en esquema `public` (staging raw)

---

## 📊 Análisis de Calidad Esperado

### Validaciones por Tabla:

**USUARIOS**
- ✓ Sin duplicados de email
- ✓ Fecha de registro válida (no futura)
- ✓ Campos obligatorios completos

**PRODUCTOS**
- ✓ Stock >= 0
- ✓ Precio > 0
- ✓ Categoría debe existir

**ORDENES**
- ✓ Monto total > 0
- ✓ Usuario debe existir
- ✓ Fecha en rango válido

**DETALLE_ORDENES**
- ✓ Cantidad > 0
- ✓ Precio unitario > 0
- ✓ Orden y producto deben existir

**RESENAS_PRODUCTOS**
- ✓ Calificación entre 1-5
- ✓ Usuario y producto válidos

---

## 🔐 Preguntas Clave para Validar Avance 1

1. ¿Se cargaron todos los datos correctamente?
2. ¿Hay inconsistencias en tipos de datos?
3. ¿Qué nivel de completitud tienen los datos?
4. ¿Existen valores atípicos o anómalos?
5. ¿Se pueden responder las preguntas de negocio con estos datos?
6. ¿Cuál es la integridad referencial?
7. ¿Qué necesita limpieza antes del modelado?

---

## 🚀 Próximas Fases

### Avance 2: Modelado Dimensional
- Definición de hechos y dimensiones
- Aplicación de SCDs
- Diseño de star schema

### Avance 3: Transformaciones con DBT
- Modelos en capas (staging → intermediate → marts)
- Tests y documentación
- Automatización con airflow (opcional)