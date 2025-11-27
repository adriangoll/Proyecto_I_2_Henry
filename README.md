# 📊 Data Warehouse para E-commerce - Proyecto Integrador

## 🎯 Objetivo General

Construir un **modelo de datos dimensional** que integre múltiples fuentes CSV de una empresa de e-commerce en crecimiento. El objetivo es centralizar datos dispares para permitir análisis eficiente y generación de reportes que faciliten la toma de decisiones informadas por parte de los ejecutivos.

**Metodología**: Arquitectura Medallón (Raw → Staging → Intermediate → Marts) + Kimball Dimensional Modeling

---

## 📑 Estructura del Proyecto

### **Avance 1: Análisis Exploratorio y Carga de Datos** ✅ ACTUAL

#### Objetivos:
- Configurar entorno relacional con PostgreSQL
- Cargar datos desde 11 archivos CSV
- Explorar estructura y calidad de datos
- Validar integridad referencial
- Responder preguntas iniciales de negocio

#### Entregables:
- ✓ Notebook Jupyter: `Avance_1_Exploracion_Carga_Datos.ipynb`
- ✓ Docker Compose configurado
- ✓ Análisis de calidad de datos
- ✓ Respuestas a preguntas de negocio iniciales
- ✓ Base de datos con 11 tablas staging

#### Archivos Clave:
```
Avance_1/
├── docker-compose.yml          # Infraestructura
├── requirements.txt             # Dependencias Python
├── scripts/
│   ├── init.sql                # Inicialización PostgreSQL
│   └── queries_exploratorias.sql
├── notebooks/
│   └── Avance_1_Exploracion_Carga_Datos.ipynb
├── data/
│   └── [11 archivos CSV]
└── docs/
    └── AVANCE_1_REPORTE.md
```

---

### **Avance 2: Modelado Dimensional** (PRÓXIMO)

#### Objetivos:
- Definir hechos y dimensiones
- Aplicar Slowly Changing Dimensions (SCDs)
- Diseñar star/snowflake schema
- Crear diagrama ER conceptual

#### Entregables:
- Diagrama dimensional (Miro/Lucidchart)
- Documento de modelado
- Diccionario de datos completo
- Script SQL de creación de tablas

---

### **Avance 3: Transformaciones con DBT** (FUTURO)

#### Objetivos:
- Implementar modelos DBT en 3 capas
- Aplicar tests y validaciones
- Documentar transformaciones
- Generar KPIs y métricas

#### Entregables:
- Proyecto DBT funcional
- Modelos en staging, intermediate, marts
- Tests automatizados
- Documentación autogenerada

---

## 🚀 Quick Start - Avance 1

### Requisitos Previos
- Docker & Docker Compose
- Python 3.9+
- Git

### 1. Clonar el Repositorio

```bash
git clone https://github.com/tuusuario/ecommerce-dw.git
cd ecommerce-dw
```

### 2. Configurar Entorno

```bash
# Crear virtualenv
python -m venv venv
source venv/bin/activate  # En Windows: venv\Scripts\activate

# Instalar dependencias
pip install -r requirements.txt
```

### 3. Iniciar Servicios con Docker

```bash
docker-compose up -d

# Verificar estado
docker-compose ps
```

**Outputs esperados:**
- PostgreSQL: `localhost:5432`
- PgAdmin: `http://localhost:5050` (admin@ecommerce.local / admin)

### 4. Crear Carpeta de Datos

```bash
mkdir -p data
# Copiar archivos CSV en data/
```

### 5. Ejecutar Notebook Jupyter

```bash
jupyter lab

# Navegar a: notebooks/Avance_1_Exploracion_Carga_Datos.ipynb
```

### 6. Monitorear en PgAdmin

1. Acceder a `http://localhost:5050`
2. Agregar servidor:
   - Host: `postgres`
   - Puerto: `5432`
   - Usuario: `ecommerce_user`
   - Contraseña: `ecommerce_password`

---

## 📊 Preguntas de Negocio - Avance 1

### VENTAS

1. ¿Cuáles son los productos más vendidos por volumen?
2. ¿Cuál es el ticket promedio por orden?
3. ¿Cuáles son las categorías con mayor número de productos vendidos?
4. ¿Qué día de la semana se generan más ventas?
5. ¿Cuántas órdenes se generan cada mes y cuál es su variación?

### PAGOS Y TRANSACCIONES

6. ¿Cuáles son los métodos de pago más utilizados?
7. ¿Cuál es el monto promedio pagado por método?
8. ¿Cuántas órdenes se pagaron con múltiples métodos?
9. ¿Cuántos pagos están en estado 'Procesando' o 'Fallido'?
10. ¿Cuál es el monto total recaudado por mes?

### USUARIOS

11. ¿Cuántos usuarios se registran por mes?
12. ¿Cuántos usuarios han realizado más de una orden?
13. ¿Cuántos usuarios registrados no han hecho compra?
14. ¿Qué usuarios han gastado más en total?
15. ¿Cuántos usuarios han dejado reseñas?

### PRODUCTOS Y STOCK

16. ¿Qué productos tienen alto stock pero bajas ventas?
17. ¿Cuántos productos están fuera de stock?
18. ¿Cuáles son los productos peor calificados?
19. ¿Qué productos tienen mayor cantidad de reseñas?
20. ¿Qué categoría tiene el mayor valor económico vendido?

---

## 📁 Fuentes de Datos (11 Tablas)

| Tabla | Filas | Columnas | Descripción |
|-------|-------|----------|-------------|
| **usuarios** | ~ | 6 | Clientes registrados |
| **categorias** | ~ | 3 | Catálogo de categorías |
| **productos** | ~ | 6 | Inventario de productos |
| **ordenes** | ~ | 5 | Órdenes de compra |
| **detalle_ordenes** | ~ | 5 | Líneas de órdenes |
| **direcciones_envio** | ~ | 8 | Datos de envío |
| **carrito** | ~ | 5 | Carrito de compras |
| **metodos_pago** | ~ | 3 | Catálogo de pagos |
| **ordenes_metodospago** | ~ | 5 | Relación orden-pago |
| **resenas_productos** | ~ | 6 | Reseñas y ratings |
| **historial** | ~ | 4 | Log de eventos |

---

## 🔍 Validaciones de Calidad - Avance 1

### Por Realizar:
- ✓ Análisis de nulidad por columna
- ✓ Detección de duplicados
- ✓ Validación de integridad referencial (FK)
- ✓ Identificación de outliers
- ✓ Análisis de distribuciones temporales
- ✓ Documentación de anomalías
- ✓ Propuestas de tratamiento

---

## 🗂️ Arquitectura de Carpetas

```
ecommerce-dw/
├── README.md                           # Este archivo
├── .gitignore
├── docker-compose.yml                  # Orquestación de servicios
│
├── data/                               # Datos fuente (CSV)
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
│   ├── init.sql                        # Inicialización PostgreSQL
│   ├── queries_exploratorias.sql       # Consultas de análisis
│   └── validaciones.sql                # Validaciones de calidad
│
├── notebooks/
│   ├── Avance_1_Exploracion_Carga_Datos.ipynb
│   ├── Avance_2_Modelado_Dimensional.ipynb      # Próximo
│   └── Avance_3_Transformaciones_DBT.ipynb      # Futuro
│
├── python/
│   ├── config.py                       # Variables de configuración
│   ├── database.py                     # Conexión SQLAlchemy
│   └── data_loader.py                  # Funciones de carga
│
├── dbt/                                # DBT (Avance 3)
│   ├── dbt_project.yml
│   ├── profiles.yml
│   ├── models/
│   └── tests/
│
├── sql/                                # Queries por dominio
│   ├── ventas/
│   ├── usuarios/
│   ├── productos/
│   └── pagos/
│
├── docs/
│   ├── AVANCE_1_REPORTE.md             # Hallazgos y conclusiones
│   ├── DICCIONARIO_DATOS.md            # Especificación de columnas
│   ├── DIAGRAMA_ER.md                  # Modelo entidad-relación
│   └── PREGUNTAS_NEGOCIO.md            # Desglose de requerimientos
│
├── requirements.txt                    # Dependencias Python
└── .env.example                        # Variables de entorno


```

---

## 🛠️ Tecnologías Utilizadas - Avance 1

| Componente | Tecnología | Versión |
|-----------|-----------|---------|
| **Base de Datos** | PostgreSQL | 15 |
| **ORM** | SQLAlchemy | 2.0+ |
| **Análisis** | Pandas | 2.0+ |
| **Notebook** | Jupyter Lab | 4.0+ |
| **Contenedorización** | Docker | Latest |
| **Orquestación** | Docker Compose | 3.8+ |
| **Python** | CPython | 3.9+ |
| **Visualización** | Matplotlib, Seaborn, Plotly | Latest |

---

## 📝 Guía de Uso - Notebook Avance 1

El notebook está dividido en **8 secciones principales**:

### 1️⃣ Setup y Configuración Inicial
- Importación de librerías
- Configuración de conexión a BD

### 2️⃣ Carga de Archivos CSV
- Lectura de 11 CSV
- Creación de tablas en PostgreSQL

### 3️⃣ Exploración Inicial
- Estructura de cada tabla
- Cantidad de registros
- Tipos de datos

### 4️⃣ Análisis de Calidad
- Estadísticas por columna
- Detección de nulos y duplicados

### 5️⃣ Detección de Problemas
- Validaciones de negocio
- Identificación de anomalías

### 6️⃣ Integridad Referencial
- Validación de FK
- Detección de huérfanos

### 7️⃣ Análisis Temporal
- Rangos de fechas
- Distribuciones temporales

### 8️⃣ Preguntas de Negocio
- 8 consultas SQL de ejemplo
- Respuestas exploratorias

---

## 🔐 Seguridad y Mejores Prácticas

### Variables de Entorno
```bash
# .env
POSTGRES_HOST=postgres
POSTGRES_PORT=5432
POSTGRES_DB=ecommerce_raw
POSTGRES_USER=ecommerce_user
POSTGRES_PASSWORD=ecommerce_password
```

### No Trackear en Git
- Archivos `.env`
- Credenciales
- Archivos de log
- Carpeta `__pycache__`

---

## 📞 Contacto y Contribuciones

Este es un proyecto académico/integrador. Para contribuir:

1. Fork el repositorio
2. Crear rama: `git checkout -b feature/tu-feature`
3. Commit: `git commit -m "Add feature"`
4. Push: `git push origin feature/tu-feature`
5. Crear Pull Request

---

## 📄 Licencia

MIT License - Ver archivo LICENSE

---

## 🗓️ Timeline

| Hito | Fecha | Estado |
|-----|-------|--------|
| Avance 1 - Carga y Exploración | Hoy | ✅ En Progreso |
| Avance 2 - Modelado Dimensional | +2 semanas | ⏳ Pendiente |
| Avance 3 - DBT y Transformaciones | +4 semanas | ⏳ Pendiente |
| Presentación Final | +6 semanas | ⏳ Pendiente |

---

## 📚 Recursos Adicionales

- [Dokumentasyon de SQLAlchemy](https://docs.sqlalchemy.org/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Kimball Dimensional Modeling](https://www.kimballgroup.com/)
- [DBT Documentation](https://docs.getdbt.com/)
- [Pandas User Guide](https://pandas.pydata.org/docs/)

---

**Last Updated**: Noviembre 2025
**Mantenedor**: Tu Nombre
**Estado**: 🟢 Activo