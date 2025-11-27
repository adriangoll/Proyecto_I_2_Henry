import os
from pathlib import Path
from dotenv import load_dotenv

# Cargar variables de entorno desde .env
load_dotenv()

# ============================================================================
# CONFIGURACIÓN DE BASE DE DATOS
# ============================================================================

class DatabaseConfig:
    """Configuración de conexión a PostgreSQL"""
    
    POSTGRES_HOST = os.getenv('POSTGRES_HOST', 'localhost')
    POSTGRES_PORT = os.getenv('POSTGRES_PORT', '5432')
    POSTGRES_DB = os.getenv('POSTGRES_DB', 'ecommerce_raw')
    POSTGRES_USER = os.getenv('POSTGRES_USER', 'ecommerce_user')
    POSTGRES_PASSWORD = os.getenv('POSTGRES_PASSWORD', 'ecommerce_password')
    
    @classmethod
    def get_connection_string(cls, dialect='postgresql'):
        """Generar string de conexión"""
        if dialect == 'postgresql':
            return (
                f'postgresql://{cls.POSTGRES_USER}:{cls.POSTGRES_PASSWORD}'
                f'@{cls.POSTGRES_HOST}:{cls.POSTGRES_PORT}/{cls.POSTGRES_DB}'
            )
        elif dialect == 'postgresql+psycopg2':
            return (
                f'postgresql+psycopg2://{cls.POSTGRES_USER}:{cls.POSTGRES_PASSWORD}'
                f'@{cls.POSTGRES_HOST}:{cls.POSTGRES_PORT}/{cls.POSTGRES_DB}'
            )
        else:
            raise ValueError(f"Dialect no soportado: {dialect}")
    
    @classmethod
    def get_connection_params(cls):
        """Retornar diccionario de parámetros de conexión"""
        return {
            'host': cls.POSTGRES_HOST,
            'port': int(cls.POSTGRES_PORT),
            'database': cls.POSTGRES_DB,
            'user': cls.POSTGRES_USER,
            'password': cls.POSTGRES_PASSWORD
        }


# ============================================================================
# CONFIGURACIÓN DE RUTAS
# ============================================================================

class PathConfig:
    """Configuración de rutas del proyecto"""
    
    # Ruta base del proyecto
    BASE_DIR = Path(__file__).resolve().parent.parent
    
    # Rutas de datos
    DATA_DIR = BASE_DIR / 'data'
    DATA_RAW_DIR = DATA_DIR / 'raw'
    DATA_PROCESSED_DIR = DATA_DIR / 'processed'
    
    # Rutas de scripts
    SCRIPTS_DIR = BASE_DIR / 'scripts'
    SQL_DIR = BASE_DIR / 'sql'
    
    # Rutas de notebooks
    NOTEBOOKS_DIR = BASE_DIR / 'notebooks'
    
    # Rutas de documentación
    DOCS_DIR = BASE_DIR / 'docs'
    
    # Rutas de DBT
    DBT_DIR = BASE_DIR / 'dbt'
    
    @classmethod
    def ensure_dirs_exist(cls):
        """Crear directorios si no existen"""
        for directory in [
            cls.DATA_RAW_DIR,
            cls.DATA_PROCESSED_DIR,
            cls.SCRIPTS_DIR,
            cls.NOTEBOOKS_DIR,
            cls.DOCS_DIR
        ]:
            directory.mkdir(parents=True, exist_ok=True)


# ============================================================================
# CONFIGURACIÓN DE LOGGING
# ============================================================================

class LoggingConfig:
    """Configuración de logging"""
    
    LOG_LEVEL = os.getenv('LOG_LEVEL', 'INFO')
    LOG_FORMAT = '%(asctime)s - %(name)s - %(levelname)s - %(message)s'
    
    # Rutas de logs
    LOGS_DIR = PathConfig.BASE_DIR / 'logs'
    
    @classmethod
    def setup_logging(cls):
        """Configurar logging"""
        import logging
        
        # Crear directorio de logs
        cls.LOGS_DIR.mkdir(parents=True, exist_ok=True)
        
        # Configurar logger
        logger = logging.getLogger('ecommerce_dw')
        logger.setLevel(cls.LOG_LEVEL)
        
        # Handler para archivo
        file_handler = logging.FileHandler(
            cls.LOGS_DIR / 'ecommerce_dw.log'
        )
        file_handler.setLevel(cls.LOG_LEVEL)
        
        # Handler para consola
        console_handler = logging.StreamHandler()
        console_handler.setLevel(cls.LOG_LEVEL)
        
        # Formatter
        formatter = logging.Formatter(cls.LOG_FORMAT)
        file_handler.setFormatter(formatter)
        console_handler.setFormatter(formatter)
        
        # Agregar handlers
        logger.addHandler(file_handler)
        logger.addHandler(console_handler)
        
        return logger


# ============================================================================
# CONFIGURACIÓN DE DATOS
# ============================================================================

class DataConfig:
    """Configuración relacionada con datos"""
    
    # Mapping de archivos CSV a tablas
    CSV_MAPPING = {
        'usuarios': 'usuarios',
        'categorias': 'categorias',
        'productos': 'productos',
        'ordenes': 'ordenes',
        'detalle_ordenes': 'detalle_ordenes',
        'direcciones_envio': 'direcciones_envio',
        'carrito': 'carrito',
        'metodos_pago': 'metodos_pago',
        'ordenes_metodospago': 'ordenes_metodospago',
        'resenas_productos': 'resenas_productos',
        'historial': 'historial'
    }
    
    # Encoding de CSV
    CSV_ENCODING = 'utf-8'
    
    # Delimitador de CSV
    CSV_DELIMITER = ','
    
    # Esquemas de la BD
    RAW_SCHEMA = 'public'
    STAGING_SCHEMA = 'staging'
    INTERMEDIATE_SCHEMA = 'intermediate'
    MARTS_SCHEMA = 'marts'


# ============================================================================
# CONFIGURACIÓN DE APLICACIÓN
# ============================================================================

class AppConfig:
    """Configuración general de la aplicación"""
    
    APP_NAME = 'Ecommerce Data Warehouse'
    APP_VERSION = '1.0.0'
    ENVIRONMENT = os.getenv('ENVIRONMENT', 'development')
    
    # Debug
    DEBUG = os.getenv('DEBUG', 'False').lower() == 'true'
    
    @classmethod
    def get_config_summary(cls):
        """Retornar resumen de configuración"""
        return {
            'app_name': cls.APP_NAME,
            'version': cls.APP_VERSION,
            'environment': cls.ENVIRONMENT,
            'debug': cls.DEBUG,
            'database_host': DatabaseConfig.POSTGRES_HOST,
            'database_port': DatabaseConfig.POSTGRES_PORT,
            'database_name': DatabaseConfig.POSTGRES_DB,
        }


# ============================================================================
# INICIALIZACIÓN
# ============================================================================

# Crear directorios al importar
PathConfig.ensure_dirs_exist()

# Configurar logging al importar
logger = LoggingConfig.setup_logging()




