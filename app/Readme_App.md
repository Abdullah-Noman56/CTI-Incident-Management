# Incident Management Web API (Flask Backend)

## Overview
Implements six REST API endpoints (/api/q1 ... /api/q6) that execute
stored procedures from `queries.sql` against the MySQL database
for the Incident Management System (SwedenAttack ERD).

---

## 1. Prerequisites
- Python 3.9+
- MySQL 8+
- Database imported using:
  1. schema.sql
  2. data.sql
  3. queries.sql

Ensure all procedures (`proc_q1` ... `proc_q6`) exist in your DB.

---

## 2. Installation

```bash
cd app
python -m venv venv
source venv/bin/activate   # or venv\Scripts\activate on Windows
pip install -r requirements.txt
python ./app/main.py