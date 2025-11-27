-- SCRIPT DE INICIALIZACIÓN - PostgreSQL
-- Base de datos: ecommerce_raw
-- Propósito: Configuración inicial del entorno (AVANCE 1)
-- ============================================================================

-- Habilitar extensiones necesarias
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pg_stat_statements";

-- Crear esquema para capas de datos (futuro)
CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS intermediate;
CREATE SCHEMA IF NOT EXISTS marts;

-- Comentarios sobre esquemas
COMMENT ON SCHEMA raw IS 'Datos sin procesar - Capa fuente (CSV importados)';
COMMENT ON SCHEMA staging IS 'Datos limpios y validados - Capa de transformación inicial';
COMMENT ON SCHEMA intermediate IS 'Datos transformados - Capa intermedia';
COMMENT ON SCHEMA marts IS 'Datos finales para consumo - Dimensiones y hechos';

-- ============================================================================
-- CONFIGURACIÓN DE PERMISOS
-- ============================================================================

-- Establecer search_path predeterminado
ALTER DATABASE ecommerce_raw SET search_path TO "$user", public, raw, staging, intermediate, marts;

-- ============================================================================
-- CREAR TABLA DE AUDITORÍA (para futuras transformaciones)
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.audit_log (
    audit_id SERIAL PRIMARY KEY,
    schema_name VARCHAR(100),
    table_name VARCHAR(100),
    operation VARCHAR(20),
    username VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    row_count INT,
    status VARCHAR(20),
    details TEXT
);

COMMENT ON TABLE public.audit_log IS 'Registro de auditoría de cargas y transformaciones';

-- ============================================================================
-- CREAR TABLA DE CALIDAD DE DATOS (para monitoreo)
-- ============================================================================

CREATE TABLE IF NOT EXISTS public.data_quality_metrics (
    metric_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    metric_name VARCHAR(100),
    metric_value NUMERIC,
    measurement_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

COMMENT ON TABLE public.data_quality_metrics IS 'Métricas de calidad de datos para monitoreo';

-- ============================================================================
-- FINALIZACION
-- ============================================================================

COMMIT;