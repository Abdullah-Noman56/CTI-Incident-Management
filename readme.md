# Incident Management System - Assignment 2

## Group Members
- **Abdullah** (Roll Number: 23I-2012)
- **Shaheer** (Roll Number: 23I-2040)

## Project Overview
This project implements a comprehensive Incident Management System with a Flask backend and interactive web frontend. The system allows security teams to analyze incident data, track response effectiveness, and generate insightful reports through six complex SQL queries.

---

## Schema Design & Modifications

### Original ERD Reuse
We reused our Assignment 1 ERD with minimal justified modifications:

### Schema Changes:
1. **Added `industry` and `size` columns to `VictimOrganization`** - Provides better categorization for analysis
2. **Added `department` and `role` to `UserAccount`** - Enables departmental performance analysis
3. **Enhanced `DeviceEndpoint` with `device_type` and `os_version`** - Better device management and tracking
4. **Added `threat_actor` to `ThreatCampaign`** - Improved threat intelligence

### Justification:
These changes enhance analytical capabilities without compromising normalization, allowing for more meaningful queries and business insights.

---

## Database Setup

### 1. Initialize Database
```bash
# Create database and load schema
mysql -u root -p < schema.sql

# Load sample data
mysql -u root -p incident_mgmt < enhanced_data.sql

# Create stored procedures
mysql -u root -p incident_mgmt < queries.sql
```

### 2. Environment Configuration
Create `.env` file:
```env
DB_HOST=localhost
DB_USER=root
DB_PASS=your_password
DB_NAME=incident_mgmt
```

---

## Backend Setup

### 1. Install Dependencies
```bash
cd app
pip install -r requirements.txt
```

### 2. Run Backend Server
```bash
python main.py
```
Server runs at: `http://localhost:5000`

---

## Frontend Access
Open `http://localhost:5000` in your web browser after starting the backend.

---

## Complex Queries Implementation

### Query 1: Incidents by Date Range
**Endpoint:** `GET /api/q1?start=YYYY-MM-DD&end=YYYY-MM-DD`

**Complexity Type:** Date Operation / Temporal Logic

**Description:**
Retrieves incidents discovered within a specified date range with temporal analysis including:
- Days open calculation
- Resolution status categorization
- Date-based filtering

**Parameters:**
- `start`: Start date (YYYY-MM-DD)
- `end`: End date (YYYY-MM-DD)

**Sample Usage:**
```
/api/q1?start=2024-08-01&end=2024-10-01
```

![Query 1 Screenshot](demo/q1-date-range.png)

---

### Query 2: Incidents by Country & Minimum Severity
**Endpoint:** `GET /api/q2?country=NAME&severity=LEVEL`

**Complexity Type:** Multi-Join Complexity (≥ 3 joins)

**Description:**
Comprehensive incident analysis with multiple joins across:
- VictimOrganization → IncidentCase → ThreatCampaign → AttackVector → DeviceEndpoint
- Provides complete incident context with organization, campaign, and device details

**Parameters:**
- `country`: Country name (e.g., "Sweden")
- `severity`: Minimum severity level (Low/Medium/High/Critical)

**Sample Usage:**
```
/api/q2?country=Sweden&severity=High
```

![Query 2 Screenshot](demo/q2-country-severity.png)

---

### Query 3: Top Responders by Effectiveness
**Endpoint:** `GET /api/q3?top_n=NUMBER`

**Complexity Type:** Window Function Usage

**Description:**
Identifies top-performing incident responders using advanced window functions:
- `RANK()` for departmental ranking
- `AVG() OVER()` for comparative analysis
- Performance categorization within departments

**Parameters:**
- `top_n`: Number of top responders to return

**Sample Usage:**
```
/api/q3?top_n=5
```

![Query 3 Screenshot](demo/q3-top-responders.png)

---

### Query 4: Versatile Responders - All Action Types
**Endpoint:** `GET /api/q4`

**Complexity Type:** Set Division Logic

**Description:**
Finds security team members who have performed EVERY type of action in incident response, demonstrating true set division:
- Identifies versatile vs. specialized responders
- Uses "for every" pattern with NOT EXISTS logic
- Provides team capability assessment

**Parameters:** None

**Sample Usage:**
```
/api/q4
```

![Query 4 Screenshot](demo/q4-versatile-responders.png)

---

### Query 5: Organizations with Critical Incidents
**Endpoint:** `GET /api/q5?min_critical=NUMBER`

**Complexity Type:** Conditional Aggregation + HAVING

**Description:**
Analyzes organizations based on incident severity distribution using conditional aggregation:
- Counts incidents by severity level using CASE statements
- Calculates severity percentages
- Filters organizations using HAVING clause

**Parameters:**
- `min_critical`: Minimum number of critical incidents required

**Sample Usage:**
```
/api/q5?min_critical=1
```

![Query 5 Screenshot](demo/q5-critical-incidents.png)

---

### Query 6: Devices and Incidents Analysis
**Endpoint:** `GET /api/q6?include_unlinked=0|1`

**Complexity Type:** Outer-Join + NULL Handling + Derived Values

**Description:**
Comprehensive device analysis with advanced NULL handling:
- COALESCE for default values
- Derived status categorization
- Optional inclusion of unlinked devices (full outer join simulation)

**Parameters:**
- `include_unlinked`: 1 to include devices without incidents, 0 for only affected devices

**Sample Usage:**
```
/api/q6?include_unlinked=1
```

![Query 6 Screenshot](demo/q6-devices-analysis.png)

---

## Technical Implementation Details

### Backend Architecture
- **Framework:** Flask with CORS support
- **Database:** MySQL with stored procedures
- **Security:** Parameterized queries to prevent SQL injection
- **Error Handling:** Comprehensive error handling with HTTP status codes

### Frontend Features
- **Responsive Design:** Bootstrap-based responsive layout
- **Interactive Queries:** Dynamic parameter input for each query
- **Data Export:** CSV download functionality
- **Error Handling:** User-friendly error messages
- **Loading Indicators:** Visual feedback during API calls

### Database Security
- All SQL queries use parameterized stored procedures
- Input validation on both frontend and backend
- No dynamic SQL concatenation

---

## Sample Data Overview

Our enhanced dataset includes:
- **10 Organizations** across different industries and countries
- **29 Incidents** with varied severity levels and types
- **8 Security Team Members** with different roles and departments
- **17 Devices** (some with incidents, some clean)
- **24 Action Records** with effectiveness ratings
- **5 Threat Campaigns** targeting different sectors

---

## Demo Instructions

### Quick Start:
1. **Setup Database:**
   ```bash
   mysql -u root -p < schema.sql
   mysql -u root -p incident_mgmt < enhanced_data.sql
   mysql -u root -p incident_mgmt < queries.sql
   ```

2. **Start Backend:**
   ```bash
   cd app
   python main.py
   ```

3. **Access Frontend:**
   Open `http://localhost:5000` in browser

### Testing All Queries:
1. **Query 1:** Set date range (e.g., 2024-08-01 to 2024-10-01)
2. **Query 2:** Filter by country (Sweden) and severity (High)
3. **Query 3:** Get top 5 responders
4. **Query 4:** View versatile responders (automatic)
5. **Query 5:** Organizations with at least 1 critical incident
6. **Query 6:** Devices analysis with unlinked devices included

---

## File Structure
```
incident_mgmt/
├── app/
│   ├── main.py              # Flask application
│   ├── queries.py           # Query execution functions
│   ├── db.py                # Database connection
│   ├── requirements.txt     # Python dependencies
│   └── templates/
│       └── index.html       # Frontend interface
├── schema.sql               # Database schema
├── data.sql                 # Enhanced sample data
├── queries.sql              # Stored procedures
├── README.md                # This file
└── demo/                    # Screenshots
    ├── q1-date-range.png
    ├── q2-country-severity.png
    ├── q3-top-responders.png
    ├── q4-versatile-responders.png
    ├── q5-critical-incidents.png
    └── q6-devices-analysis.png
```

---

## Security Features
- ✅ Parameterized SQL queries
- ✅ Input validation
- ✅ CORS configuration
- ✅ Error handling without information leakage
- ✅ No hardcoded credentials

---

## Bonus Features
- **CSV Export:** Download query results as CSV files
- **Responsive Design:** Works on desktop and mobile devices
- **Loading Indicators:** Visual feedback during operations
- **Comprehensive Error Handling:** User-friendly error messages
- **Advanced Analytics:** Window functions and set operations

---

## Troubleshooting

### Common Issues:
1. **Database Connection Failed**
   - Check MySQL service is running
   - Verify credentials in environment variables

2. **Stored Procedures Not Found**
   - Ensure queries.sql executed successfully
   - Check database permissions

3. **CORS Errors**
   - Verify Flask-CORS is installed
   - Check backend is running on port 5000

### Support:
For any issues, check the browser console for detailed error messages and refer to the application logs in the terminal where Flask is running.

---

**Submitted By:** Abdullah & Shaheer  
**Date:** November 2025
**Course:** Database Systems

