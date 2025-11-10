# app/queries.py
import sys
import os
# Add the current directory to Python path
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

from db import get_db_connection  # Change to absolute import

def call_proc(proc_name, params=()):
    """Generic helper to call stored procedure and return rows."""
    conn = get_db_connection()
    if not conn:
        return {"error": "Database connection failed"}, 500
    try:
        cursor = conn.cursor(dictionary=True)
        cursor.callproc(proc_name, params)
        results = []
        # Collect result sets from each cursor
        for result in cursor.stored_results():
            results.extend(result.fetchall())
        conn.commit()
        return results, 200
    except Exception as e:
        return {"error": str(e)}, 500
    finally:
        if conn.is_connected():
            cursor.close()
            conn.close()

# Individual wrappers for clarity
def q1(start_date, end_date):
    return call_proc("proc_q1", (start_date, end_date))

def q2(country, min_severity):
    return call_proc("proc_q2", (country, min_severity))

def q3(top_n):
    return call_proc("proc_q3", (top_n,))

def q4():
    return call_proc("proc_q4")

def q5(min_critical):
    return call_proc("proc_q5", (min_critical,))

def q6(include_unlinked):
    return call_proc("proc_q6", (include_unlinked,))