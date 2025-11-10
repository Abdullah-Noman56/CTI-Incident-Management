-- ===============================
--  Database Schema: Incident Management System
--  Author: Abdullah + Shaheer 
--  Assignment 2 - Database Systems
-- ===============================

-- ===============================================
-- schema_fixed.sql
-- Fixed schema for MySQL compatibility
-- ===============================================

-- Victim Organizations
CREATE TABLE VictimOrganization (
    org_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    country VARCHAR(60),
    type VARCHAR(50),
    impact_summary TEXT,
    notification_date DATE
);

-- Threat Campaigns
CREATE TABLE ThreatCampaign (
    campaign_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    actor_group VARCHAR(80),
    target_sector VARCHAR(50),
    start_date DATE,
    end_date DATE
);

-- Incident Cases
CREATE TABLE IncidentCase (
    case_id INT AUTO_INCREMENT PRIMARY KEY,
    org_id INT,
    campaign_id INT,
    title VARCHAR(200),
    description TEXT,
    severity_level ENUM('Low', 'Medium', 'High', 'Critical'),
    discovery_date DATE,
    resolution_date DATE,
    FOREIGN KEY (org_id) REFERENCES VictimOrganization(org_id),
    FOREIGN KEY (campaign_id) REFERENCES ThreatCampaign(campaign_id)
);

-- Device Endpoints
CREATE TABLE DeviceEndpoint (
    device_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT,
    hostname VARCHAR(100),
    ip_address VARCHAR(45),
    os_version VARCHAR(50),
    subnet VARCHAR(20),
    city VARCHAR(50),
    FOREIGN KEY (case_id) REFERENCES IncidentCase(case_id)
);

-- User Roles
CREATE TABLE UserRole (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50),
    description TEXT,
    permissions VARCHAR(200)
);

-- User Accounts
CREATE TABLE UserAccount (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    role_id INT,
    username VARCHAR(50),
    email VARCHAR(100),
    is_active BOOLEAN,
    last_login DATETIME,
    FOREIGN KEY (role_id) REFERENCES UserRole(role_id)
);

-- Audit Logs
CREATE TABLE AuditLog (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT,
    user_id INT,
    action_taken TEXT,
    result TEXT,
    log_hash VARCHAR(100),
    FOREIGN KEY (case_id) REFERENCES IncidentCase(case_id),
    FOREIGN KEY (user_id) REFERENCES UserAccount(user_id)
);

-- Actions Taken
CREATE TABLE ActionsTaken (
    action_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT,
    user_id INT,
    response_type VARCHAR(100),
    response_time TIME,
    effectiveness_rating INT,
    FOREIGN KEY (case_id) REFERENCES IncidentCase(case_id),
    FOREIGN KEY (user_id) REFERENCES UserAccount(user_id)
);

-- Attack Vectors
CREATE TABLE AttackVector (
    vector_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT,
    vector_type VARCHAR(50),
    delivery_method VARCHAR(50),
    exploit_mechanism VARCHAR(100),
    initial_access_timestamp DATETIME,
    FOREIGN KEY (case_id) REFERENCES IncidentCase(case_id)
);

-- Evidence Artifacts
CREATE TABLE EvidenceArtifact (
    artifact_id INT AUTO_INCREMENT PRIMARY KEY,
    case_id INT,
    file_name VARCHAR(150),
    file_hash VARCHAR(100),
    encryption_algorithm VARCHAR(50),
    first_captured DATETIME,
    FOREIGN KEY (case_id) REFERENCES IncidentCase(case_id)
);