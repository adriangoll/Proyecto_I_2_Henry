from sqlalchemy import create_engine, text

CONNECTION_STRING = 'postgresql://ecommerce_user:ecommerce_password@localhost:5432/ecommerce_raw'
engine = create_engine(CONNECTION_STRING)

with engine.connect() as conn:
    result = conn.execute(text("SELECT version()"))
    print("✓ Conexión exitosa a PostgreSQL")
    print(result.fetchone())