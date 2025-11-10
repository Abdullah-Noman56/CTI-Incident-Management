# app/db.py
import mysql.connector
from mysql.connector import Error
import os

def get_db_connection():
    """Create and return a new database connection."""
    try:
        connection = mysql.connector.connect(
            host=os.getenv("DB_HOST", "localhost"),
            user=os.getenv("DB_USER", "root"),
            password=os.getenv("DB_PASS", "abdullah"),
            database=os.getenv("DB_NAME", "incident_mgmt"),
            auth_plugin='mysql_native_password'
        )
        return connection
    except Error as e:
        print(f"Database connection error: {e}")
        return None

def init_database():
    """Initialize the database by creating schema and inserting data"""
    try:
        # Connect to MySQL (without database first)
        connection = mysql.connector.connect(
            host=os.getenv("DB_HOST", "localhost"),
            user=os.getenv("DB_USER", "root"),
            password=os.getenv("DB_PASS", ""),
            auth_plugin='mysql_native_password'
        )
        
        cursor = connection.cursor()
        
        # Create database if not exists
        cursor.execute("CREATE DATABASE IF NOT EXISTS incident_mgmt")
        cursor.execute("USE incident_mgmt")
        
        print("Database created successfully!")
        
        # Read and execute schema.sql
        with open('schema.sql', 'r', encoding='utf-8') as file:
            schema_sql = file.read()
        
        # Split by semicolon and execute each statement
        for statement in schema_sql.split(';'):
            if statement.strip():
                try:
                    cursor.execute(statement)
                except Error as e:
                    print(f"Warning: {e}")
        
        print("Schema created successfully!")
        
        # Read and execute data.sql
        with open('data.sql', 'r', encoding='utf-8') as file:
            data_sql = file.read()
        
        # Split by semicolon and execute each statement
        for statement in data_sql.split(';'):
            if statement.strip():
                try:
                    cursor.execute(statement)
                except Error as e:
                    print(f"Warning: {e}")
        
        print("Data inserted successfully!")
        
        # Read and execute queries.sql (stored procedures)
        with open('queries.sql', 'r', encoding='utf-8') as file:
            queries_sql = file.read()
        
        # For stored procedures, we need to handle the DELIMITER
        # Remove DELIMITER commands and use standard execution
        queries_sql = queries_sql.replace('DELIMITER $$', '').replace('$$', '')
        
        for statement in queries_sql.split(';'):
            if statement.strip() and 'CREATE PROCEDURE' in statement:
                try:
                    cursor.execute(statement)
                except Error as e:
                    print(f"Warning: {e}")
        
        print("Stored procedures created successfully!")
        
        connection.commit()
        print("Database initialization completed!")
        
    except Error as e:
        print(f"Error during initialization: {e}")
    finally:
        if connection.is_connected():
            cursor.close()
            connection.close()