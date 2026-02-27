import psycopg2
import psycopg2.extras
import streamlit as st
import os

def get_connection():
    """Get PostgreSQL database connection."""
    try:
        conn = psycopg2.connect(
            host=st.secrets.get("DB_HOST", os.getenv("DB_HOST", "localhost")),
            port=st.secrets.get("DB_PORT", os.getenv("DB_PORT", "5432")),
            database=st.secrets.get("DB_NAME", os.getenv("DB_NAME", "cricbuzz_db")),
            user=st.secrets.get("DB_USER", os.getenv("DB_USER", "postgres")),
            password=st.secrets.get("DB_PASSWORD", os.getenv("DB_PASSWORD", "")),
        )
        return conn
    except Exception as e:
        st.error(f"Database connection failed: {e}")
        return None

def execute_query(query, params=None, fetch=True):
    """Execute a SQL query and return results as list of dicts."""
    conn = get_connection()
    if not conn:
        return None
    try:
        with conn.cursor(cursor_factory=psycopg2.extras.RealDictCursor) as cur:
            cur.execute(query, params)
            if fetch:
                return [dict(row) for row in cur.fetchall()]
            else:
                conn.commit()
                return cur.rowcount
    except Exception as e:
        conn.rollback()
        st.error(f"Query error: {e}")
        return None
    finally:
        conn.close()

def execute_write(query, params=None):
    """Execute INSERT/UPDATE/DELETE."""
    return execute_query(query, params, fetch=False)
