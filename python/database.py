from sqlalchemy import create_engine, inspect, event
from sqlalchemy.orm import sessionmaker, declarative_base
from sqlalchemy.pool import QueuePool
import logging

from config import DatabaseConfig, AppConfig

# Logger
logger = logging.getLogger('ecommerce_dw.database')

# Base para modelos ORM
Base = declarative_base()


class DatabaseConnection:
    """Gestor de conexión a base de datos"""
    
    _engine = None
    _session_maker = None
    
    @classmethod
    def get_engine(cls, echo=False):
        """Obtener engine de SQLAlchemy"""
        if cls._engine is None:
            try:
                connection_string = DatabaseConfig.get_connection_string(
                    dialect='postgresql+psycopg2'
                )
                
                cls._engine = create_engine(
                    connection_string,
                    echo=echo,
                    poolclass=QueuePool,
                    pool_size=10,
                    max_overflow=20,
                    pool_pre_ping=True,  # Verificar conexión antes de usar
                    pool_recycle=3600  # Reciclar conexiones cada hora
                )
                
                logger.info(
                    f"Engine creado para {DatabaseConfig.POSTGRES_DB} "
                    f"en {DatabaseConfig.POSTGRES_HOST}:{DatabaseConfig.POSTGRES_PORT}"
                )
                
            except Exception as e:
                logger.error(f"Error al crear engine: {str(e)}")
                raise
        
        return cls._engine
    
    @classmethod
    def get_session(cls):
        """Obtener sesión ORM"""
        if cls._session_maker is None:
            engine = cls.get_engine()
            cls._session_maker = sessionmaker(bind=engine)
        
        return cls._session_maker()
    
    @classmethod
    def test_connection(cls):
        """Probar conexión a base de datos"""
        try:
            engine = cls.get_engine()
            with engine.connect() as conn:
                result = conn.execute(
                    "SELECT version() as version"
                )
                version = result.fetchone()
                logger.info(f"✓ Conexión exitosa: {version[0]}")
                return True
        except Exception as e:
            logger.error(f"✗ Error de conexión: {str(e)}")
            return False
    
    @classmethod
    def close(cls):
        """Cerrar conexión"""
        if cls._engine is not None:
            cls._engine.dispose()
            cls._engine = None
            cls._session_maker = None
            logger.info("Conexión cerrada")


class DatabaseUtils:
    """Utilidades de base de datos"""
    
    @staticmethod
    def list_tables(schema='public'):
        """Listar tablas en un esquema"""
        engine = DatabaseConnection.get_engine()
        inspector = inspect(engine)
        tables = inspector.get_table_names(schema=schema)
        return tables
    
    @staticmethod
    def get_table_info(table_name, schema='public'):
        """Obtener información de una tabla"""
        engine = DatabaseConnection.get_engine()
        inspector = inspect(engine)
        
        columns = inspector.get_columns(table_name, schema=schema)
        primary_keys = inspector.get_pk_constraint(table_name, schema=schema)
        foreign_keys = inspector.get_foreign_keys(table_name, schema=schema)
        
        return {
            'columns': columns,
            'primary_keys': primary_keys,
            'foreign_keys': foreign_keys
        }
    
    @staticmethod
    def get_row_count(table_name):
        """Contar filas en una tabla"""
        from sqlalchemy import text
        
        engine = DatabaseConnection.get_engine()
        with engine.connect() as conn:
            result = conn.execute(
                text(f"SELECT COUNT(*) FROM {table_name}")
            )
            count = result.fetchone()[0]
            return count
    
    @staticmethod
    def truncate_table(table_name):
        """Vaciar tabla"""
        from sqlalchemy import text
        
        engine = DatabaseConnection.get_engine()
        with engine.connect() as conn:
            conn.execute(text(f"TRUNCATE TABLE {table_name}"))
            conn.commit()
            logger.info(f"Tabla {table_name} vaciada")


class SessionContextManager:
    """Context manager para sesiones"""
    
    def __init__(self):
        self.session = None
    
    def __enter__(self):
        self.session = DatabaseConnection.get_session()
        return self.session
    
    def __exit__(self, exc_type, exc_val, exc_tb):
        if self.session:
            self.session.close()