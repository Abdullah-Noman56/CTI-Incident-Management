-- Incident Management System - Complex Queries
-- Each query demonstrates specific complexity requirements

DELIMITER $$

-- Query 1: Date Operation / Temporal Logic
-- Complexity: Date arithmetic and BETWEEN intervals
-- Parameters: p_start_date, p_end_date
-- Description: Finds incidents within a date range and calculates days open
CREATE PROCEDURE proc_q1(IN p_start_date DATE, IN p_end_date DATE)
BEGIN
  SELECT
    ic.case_id,
    vo.name AS organization_name,
    ic.title AS incident_title,
    ic.severity_level,
    ic.discovery_date,
    ic.resolution_date,
    -- Date arithmetic: Calculate days open (resolved or still open)
    DATEDIFF(COALESCE(ic.resolution_date, CURRENT_DATE), ic.discovery_date) AS days_open,
    -- Temporal logic: Categorize based on resolution status
    CASE 
      WHEN ic.resolution_date IS NULL THEN 'Open'
      WHEN DATEDIFF(ic.resolution_date, ic.discovery_date) > 30 THEN 'Long Resolution'
      ELSE 'Normal Resolution'
    END AS resolution_category
  FROM IncidentCase ic
  LEFT JOIN VictimOrganization vo ON ic.org_id = vo.org_id
  WHERE ic.discovery_date BETWEEN p_start_date AND p_end_date
  ORDER BY ic.discovery_date DESC, days_open DESC;
END$$

-- Query 2: Multi-Join Complexity (≥ 3 joins)
-- Complexity: Multiple joins with different join types
-- Parameters: p_country, p_min_severity
-- Description: Comprehensive incident details with organization, campaign, and device info
CREATE PROCEDURE proc_q2(IN p_country VARCHAR(60), IN p_min_severity VARCHAR(10))
BEGIN
  SELECT
    ic.case_id,
    ic.title AS incident_title,
    vo.name AS organization_name,
    vo.country,
    tc.name AS campaign_name,
    tc.threat_actor,
    av.vector_type AS attack_vector,
    de.hostname AS affected_device,
    de.ip_address,
    ic.severity_level,
    ic.discovery_date,
    -- Additional calculated fields
    CONCAT(vo.name, ' - ', vo.country) AS org_location
  FROM IncidentCase ic
  -- Inner join for mandatory organization relationship
  INNER JOIN VictimOrganization vo ON ic.org_id = vo.org_id
  -- Left joins for optional relationships
  LEFT JOIN ThreatCampaign tc ON ic.campaign_id = tc.campaign_id
  LEFT JOIN AttackVector av ON ic.case_id = av.case_id
  LEFT JOIN DeviceEndpoint de ON ic.case_id = de.case_id
  WHERE vo.country = p_country
    AND ic.severity_level >= p_min_severity
  ORDER BY ic.severity_level DESC, ic.discovery_date DESC;
END$$

-- Query 3: Window Function Usage
-- Complexity: RANK() and AVG() OVER() window functions
-- Parameters: p_top_n
-- Description: Top responders with ranking and comparative analysis
CREATE PROCEDURE proc_q3(IN p_top_n INT)
BEGIN
  WITH responder_stats AS (
    SELECT
      at.user_id,
      ua.username,
      ua.department,
      ROUND(AVG(at.effectiveness_rating), 2) AS avg_effectiveness,
      COUNT(*) AS total_actions_taken,
      -- Window function: Rank responders within their department
      RANK() OVER (PARTITION BY ua.department ORDER BY AVG(at.effectiveness_rating) DESC) AS dept_rank,
      -- Window function: Compare to department average
      ROUND(AVG(at.effectiveness_rating) - AVG(AVG(at.effectiveness_rating)) 
            OVER (PARTITION BY ua.department), 2) AS vs_department_avg
    FROM ActionsTaken at
    INNER JOIN UserAccount ua ON at.user_id = ua.user_id
    GROUP BY at.user_id, ua.username, ua.department
  )
  SELECT
    user_id,
    username,
    department,
    avg_effectiveness,
    total_actions_taken,
    dept_rank,
    vs_department_avg,
    -- Performance categorization using window function results
    CASE 
      WHEN dept_rank = 1 THEN 'Top Performer'
      WHEN vs_department_avg > 0 THEN 'Above Average'
      ELSE 'Needs Improvement'
    END AS performance_category
  FROM responder_stats
  ORDER BY avg_effectiveness DESC
  LIMIT p_top_n;
END$$

-- Query 4: Set Division Logic
-- Complexity: "For every" pattern - organizations with ALL severity levels
-- Parameters: None (set division doesn't typically need parameters)
-- Description: Finds organizations that have experienced incidents of EVERY severity level present in the system
CREATE PROCEDURE proc_q4()
BEGIN
  -- Get all distinct severity levels that exist in the system
  WITH all_severities AS (
    SELECT DISTINCT severity_level 
    FROM IncidentCase 
    WHERE severity_level IS NOT NULL
  ),
  -- Get organizations and the severity levels they have experienced
  org_severities AS (
    SELECT DISTINCT 
      vo.org_id,
      vo.name AS organization_name,
      ic.severity_level
    FROM VictimOrganization vo
    INNER JOIN IncidentCase ic ON vo.org_id = ic.org_id
    WHERE ic.severity_level IS NOT NULL
  ),
  -- Count how many distinct severity levels each organization has
  org_severity_counts AS (
    SELECT 
      org_id,
      organization_name,
      COUNT(DISTINCT severity_level) AS distinct_severities
    FROM org_severities
    GROUP BY org_id, organization_name
  )
  SELECT
    osc.org_id,
    osc.organization_name,
    osc.distinct_severities,
    (SELECT COUNT(*) FROM all_severities) AS total_severity_levels,
    -- Set division success indicator
    CASE 
      WHEN osc.distinct_severities = (SELECT COUNT(*) FROM all_severities) THEN 'YES'
      ELSE 'NO'
    END AS has_all_severities,
    -- List the actual severity levels the organization has
    (SELECT GROUP_CONCAT(DISTINCT severity_level ORDER BY 
        CASE severity_level
          WHEN 'Critical' THEN 1
          WHEN 'High' THEN 2
          WHEN 'Medium' THEN 3
          WHEN 'Low' THEN 4
          ELSE 5
        END SEPARATOR ', ')
     FROM org_severities os 
     WHERE os.org_id = osc.org_id) AS severity_levels_present
  FROM org_severity_counts osc
  -- HAVING clause for set division condition - organizations with ALL severity levels
  HAVING osc.distinct_severities = (SELECT COUNT(*) FROM all_severities)
  ORDER BY osc.distinct_severities DESC, osc.organization_name;
END$$
-- Query 5: Conditional Aggregation + HAVING
-- Complexity: Conditional counting with HAVING filter
-- Parameters: p_min_critical_count
-- Description: Organizations filtered by minimum critical incident threshold
CREATE PROCEDURE proc_q5(IN p_min_critical_count INT)
BEGIN
  SELECT
    vo.org_id,
    vo.name AS organization_name,
    vo.country,
    vo.industry,
    -- Conditional aggregation: Count incidents by severity
    COUNT(ic.case_id) AS total_incidents,
    SUM(CASE WHEN ic.severity_level = 'Critical' THEN 1 ELSE 0 END) AS critical_incidents,
    SUM(CASE WHEN ic.severity_level = 'High' THEN 1 ELSE 0 END) AS high_incidents,
    SUM(CASE WHEN ic.severity_level = 'Medium' THEN 1 ELSE 0 END) AS medium_incidents,
    SUM(CASE WHEN ic.severity_level = 'Low' THEN 1 ELSE 0 END) AS low_incidents,
    -- Calculate percentages using conditional aggregation
    ROUND(
      (SUM(CASE WHEN ic.severity_level = 'Critical' THEN 1 ELSE 0 END) * 100.0 / 
      NULLIF(COUNT(ic.case_id), 0)), 2
    ) AS critical_percentage,
    -- Additional metrics
    MIN(ic.discovery_date) AS first_incident_date,
    MAX(ic.discovery_date) AS latest_incident_date
  FROM VictimOrganization vo
  LEFT JOIN IncidentCase ic ON vo.org_id = ic.org_id
  GROUP BY vo.org_id, vo.name, vo.country, vo.industry
  -- HAVING with conditional aggregation filter
  HAVING critical_incidents >= p_min_critical_count
  ORDER BY critical_incidents DESC, total_incidents DESC;
END$$

-- Query 6: Outer-Join + NULL Handling + Derived Values
-- Complexity: Handling missing data with outer joins and COALESCE
-- Parameters: p_include_unlinked
-- Description: Comprehensive device-incident mapping with NULL handling
CREATE PROCEDURE proc_q6(IN p_include_unlinked TINYINT)
BEGIN
  IF p_include_unlinked = 1 THEN
    -- Include devices without incidents (full outer join simulation)
    SELECT
      -- Handle NULL values from outer joins
      COALESCE(ic.case_id, 'N/A') AS case_id,
      COALESCE(ic.title, 'No Incident') AS incident_title,
      COALESCE(vo.name, 'No Organization') AS organization_name,
      de.device_id,
      de.hostname,
      de.ip_address,
      de.device_type,
      -- Derived values with NULL handling
      COALESCE(ic.severity_level, 'No Incident') AS severity_level,
      ic.discovery_date,
      ic.resolution_date,
      -- Date arithmetic with NULL handling
      COALESCE(
        DATEDIFF(ic.resolution_date, ic.discovery_date),
        DATEDIFF(CURRENT_DATE, ic.discovery_date),
        NULL
      ) AS days_involved,
      -- Status categorization considering NULL values
      CASE 
        WHEN ic.case_id IS NULL THEN 'No Incident'
        WHEN ic.resolution_date IS NULL THEN 'Incident Open'
        ELSE 'Incident Resolved'
      END AS device_status
    FROM DeviceEndpoint de
    LEFT JOIN IncidentCase ic ON de.case_id = ic.case_id
    LEFT JOIN VictimOrganization vo ON ic.org_id = vo.org_id
    ORDER BY 
      CASE WHEN ic.case_id IS NULL THEN 1 ELSE 0 END, -- Unlinked devices first
      ic.discovery_date DESC;
  ELSE
    -- Only devices with incidents
    SELECT
      ic.case_id,
      ic.title AS incident_title,
      vo.name AS organization_name,
      de.device_id,
      de.hostname,
      de.ip_address,
      de.device_type,
      ic.severity_level,
      ic.discovery_date,
      ic.resolution_date,
      -- Derived values
      DATEDIFF(
        COALESCE(ic.resolution_date, CURRENT_DATE), 
        ic.discovery_date
      ) AS days_open,
      -- Risk categorization based on severity and duration
      CASE 
        WHEN ic.severity_level = 'Critical' AND 
             DATEDIFF(COALESCE(ic.resolution_date, CURRENT_DATE), ic.discovery_date) > 7 
        THEN 'High Risk - Extended Critical'
        WHEN ic.severity_level = 'Critical' THEN 'High Risk'
        WHEN ic.severity_level = 'High' THEN 'Medium Risk'
        ELSE 'Standard Risk'
      END AS risk_assessment
    FROM IncidentCase ic
    INNER JOIN DeviceEndpoint de ON ic.case_id = de.case_id
    LEFT JOIN VictimOrganization vo ON ic.org_id = vo.org_id
    ORDER BY ic.severity_level DESC, days_open DESC;
  END IF;
END$$

DELIMITER ;