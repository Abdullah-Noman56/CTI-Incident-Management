-- ===============================================
--  Sample Data: Incident Management System
--  Author: Abdullah + Shaheer
--  Assignment 2 - Database Systems
-- ===============================================
use incident_mgmt;
-- -----------------------------------------------
-- Victim Organizations
-- -----------------------------------------------
INSERT INTO VictimOrganization (name, country, type, impact_summary, notification_date) VALUES
('Nordic Bank', 'Sweden', 'Finance', 'Customer data leak detected', '2024-09-18'),
('MediTech AB', 'Sweden', 'Healthcare', 'Ransomware attack on EMR servers', '2024-10-05'),
('EduNet University', 'Sweden', 'Education', 'Phishing campaign targeting staff', '2024-08-23'),
('SwedLogistics', 'Sweden', 'Transportation', 'Operational disruption due to malware', '2024-09-11'),
('Arctic Energy', 'Norway', 'Energy', 'Power control system breach', '2024-07-02'),
('TeleNord', 'Norway', 'Telecom', 'VoIP server DDoS attack', '2024-08-15'),
('FinServe Group', 'Finland', 'Finance', 'Credential stuffing attempt', '2024-09-30'),
('BalticHealth', 'Estonia', 'Healthcare', 'Malware in lab systems', '2024-08-20'),
('Stockholm Metro', 'Sweden', 'Transportation', 'Control system outage', '2024-10-01'),
('NordDefense', 'Sweden', 'Government', 'APT detected in network logs', '2024-09-25'),
('Scandinavian Airlines', 'Sweden', 'Transportation', 'Booking system compromised', '2024-10-10'),
('Helsinki University', 'Finland', 'Education', 'Research data theft', '2024-09-05'),
('Oslo City Hospital', 'Norway', 'Healthcare', 'Patient records encrypted', '2024-08-28'),
('Nordic Investment Bank', 'Denmark', 'Finance', 'SWIFT transaction fraud', '2024-10-12'),
('Tallinn Port Authority', 'Estonia', 'Transportation', 'Cargo tracking system down', '2024-09-15'),
('Copenhagen Power', 'Denmark', 'Energy', 'SCADA system intrusion', '2024-10-08'),
('Reykjavik Data Center', 'Iceland', 'Technology', 'Physical security breach', '2024-09-22'),
('Bergen Shipping', 'Norway', 'Transportation', 'Navigation system malware', '2024-10-03'),
('Stockholm FinTech', 'Sweden', 'Finance', 'Cryptocurrency wallet breach', '2024-09-28'),
('Nordic Research Institute', 'Sweden', 'Education', 'Intellectual property theft', '2024-10-15');

-- -----------------------------------------------
-- Threat Campaigns
-- -----------------------------------------------
INSERT INTO ThreatCampaign (name, actor_group, target_sector, start_date, end_date) VALUES
('Polar Bear', 'APT41', 'Finance', '2024-07-01', '2024-12-01'),
('Iron Raven', 'DarkHydra', 'Healthcare', '2024-08-01', '2024-12-30'),
('Silver Pike', 'HacktivistGroup', 'Government', '2024-06-10', '2024-11-10'),
('IceScorpion', 'Unknown', 'Energy', '2024-05-15', '2024-09-15'),
('Blue Vortex', 'ScriptKiddies', 'Education', '2024-07-25', '2024-10-25'),
('Midnight Sun', 'Lazarus Group', 'Finance', '2024-08-10', '2024-11-30'),
('Frost Wolf', 'Cobalt Gang', 'Healthcare', '2024-09-01', '2024-12-15'),
('Arctic Fox', 'FIN7', 'Retail', '2024-07-15', '2024-10-31'),
('Snow Leopard', 'MuddyWater', 'Government', '2024-08-20', '2024-11-20'),
('Glacier Storm', 'APT29', 'Technology', '2024-06-01', '2024-10-15'),
('Northern Lights', 'Turla', 'Energy', '2024-07-10', '2024-11-05'),
('Viking Raid', 'Carbanak', 'Finance', '2024-08-05', '2024-12-10'),
('Fjord Serpent', 'BlackTech', 'Telecom', '2024-09-12', '2024-11-25'),
('Baltic Tempest', 'TA505', 'Multiple', '2024-07-20', '2024-10-20'),
('Nordic Hawk', 'Wizard Spider', 'Healthcare', '2024-08-15', '2024-12-05'),
('Midnight Blizzard', 'Cozy Bear', 'Government', '2024-06-25', '2024-11-15'),
('Frozen Shield', 'Conti', 'Education', '2024-09-05', '2024-10-30'),
('Crystal Maze', 'REvil', 'Technology', '2024-08-25', '2024-11-28'),
('Ice Phoenix', 'LockBit', 'Multiple', '2024-07-30', '2024-12-20'),
('Polar Night', 'Clop', 'Finance', '2024-09-10', '2024-11-10');

-- -----------------------------------------------
-- Incident Cases
-- -----------------------------------------------
INSERT INTO IncidentCase (org_id, campaign_id, title, description, severity_level, discovery_date, resolution_date) VALUES
(1, 1, 'Bank Web Portal Breach', 'Unauthorized SQL injection on customer login portal', 'High', '2024-09-18', '2024-09-21'),
(2, 2, 'Ransomware in Lab Server', 'Encryption malware propagated via SMB share', 'Critical', '2024-10-05', '2024-10-09'),
(3, 5, 'Phishing Campaign Faculty', 'Mass email impersonating IT support', 'Medium', '2024-08-23', '2024-08-25'),
(4, 4, 'Malware in Logistics App', 'Trojan embedded in update package', 'High', '2024-09-11', '2024-09-14'),
(5, 4, 'Energy Control System Intrusion', 'Remote access via stolen credentials', 'Critical', '2024-07-02', '2024-07-05'),
(6, 1, 'DDoS on Telecom Servers', 'Botnet-driven flood on SIP ports', 'High', '2024-08-15', '2024-08-16'),
(7, 1, 'Bank Mobile API Enumeration', 'Abuse of unsecured endpoint', 'Low', '2024-09-30', '2024-10-02'),
(8, 2, 'Healthcare Credential Leak', 'Insider data exfiltration', 'High', '2024-08-20', '2024-08-22'),
(9, 5, 'Transport Ticket Phish', 'Fake ticket refund emails', 'Medium', '2024-10-01', '2024-10-03'),
(10, 3, 'APT Persistence in Gov Network', 'Malware beaconing to foreign C2', 'Critical', '2024-09-25', '2024-09-29'),
(11, 6, 'Airline Booking System Hack', 'Fraudulent ticket generation', 'High', '2024-10-10', '2024-10-13'),
(12, 7, 'University Research Theft', 'Sensitive research data exfiltrated', 'Critical', '2024-09-05', '2024-09-09'),
(13, 8, 'Hospital Ransomware Attack', 'Patient care systems encrypted', 'Critical', '2024-08-28', '2024-09-02'),
(14, 9, 'Bank Transfer Fraud', 'Unauthorized SWIFT transactions', 'High', '2024-10-12', '2024-10-15'),
(15, 10, 'Port Operations Disruption', 'Cargo management system failure', 'Medium', '2024-09-15', '2024-09-18'),
(16, 11, 'Power Grid Compromise', 'SCADA system remote access', 'Critical', '2024-10-08', '2024-10-11'),
(17, 12, 'Data Center Intrusion', 'Physical access to server rooms', 'High', '2024-09-22', '2024-09-25'),
(18, 13, 'Shipping Navigation Attack', 'GPS spoofing on vessels', 'Medium', '2024-10-03', '2024-10-06'),
(19, 14, 'Crypto Exchange Breach', 'Digital wallet private keys stolen', 'Critical', '2024-09-28', '2024-10-01'),
(20, 15, 'Research Data Breach', 'Patent documents leaked', 'High', '2024-10-15', '2024-10-18');

-- -----------------------------------------------
-- Device Endpoints
-- -----------------------------------------------
INSERT INTO DeviceEndpoint (case_id, hostname, ip_address, os_version, subnet, city) VALUES
(1,'srv-bank01','10.0.0.10','Ubuntu 22.04','10.0.0.0/24','Stockholm'),
(2,'medsrv01','10.5.0.5','Windows Server 2019','10.5.0.0/24','Gothenburg'),
(3,'edustaff01','10.10.1.23','Windows 10','10.10.1.0/24','Stockholm'),
(4,'logisapp01','10.15.1.45','Ubuntu 20.04','10.15.1.0/24','Malmo'),
(5,'energyctrl01','172.16.5.10','Red Hat 9','172.16.5.0/24','Oslo'),
(6,'telnet01','192.168.2.14','Debian 11','192.168.2.0/24','Bergen'),
(7,'bankapi02','10.0.0.22','Ubuntu 22.04','10.0.0.0/24','Helsinki'),
(8,'medoff01','10.5.0.8','Windows 11','10.5.0.0/24','Tallinn'),
(9,'metro01','192.168.3.7','CentOS 8','192.168.3.0/24','Stockholm'),
(10,'govsrv01','10.20.0.5','Windows Server 2016','10.20.0.0/24','Stockholm'),
(11,'airweb01','10.25.1.10','Windows Server 2022','10.25.1.0/24','Stockholm'),
(12,'reslab01','10.30.2.15','Ubuntu 20.04','10.30.2.0/24','Helsinki'),
(13,'hospdb01','10.35.3.20','Windows Server 2019','10.35.3.0/24','Oslo'),
(14,'swiftsrv01','10.40.4.25','Red Hat 8','10.40.4.0/24','Copenhagen'),
(15,'portops01','10.45.5.30','Debian 10','10.45.5.0/24','Tallinn'),
(16,'scada01','172.16.10.50','CentOS 7','172.16.10.0/24','Copenhagen'),
(17,'dc-mgmt01','192.168.10.100','VMware ESXi','192.168.10.0/24','Reykjavik'),
(18,'navsys01','10.50.6.35','Windows 10','10.50.6.0/24','Bergen'),
(19,'cryptonode01','10.55.7.40','Ubuntu 22.04','10.55.7.0/24','Stockholm'),
(20,'research01','10.60.8.45','Windows 11','10.60.8.0/24','Stockholm');

-- -----------------------------------------------
-- User Roles
-- -----------------------------------------------
INSERT INTO UserRole (role_name, description, permissions) VALUES
('Analyst','Investigates and documents incidents','read,write,query'),
('Responder','Executes response actions','execute,update'),
('Manager','Approves cases and reviews logs','approve,review'),
('Auditor','Performs audits and checks compliance','read,report'),
('Admin','Full system access','all'),
('SOC Level 1','Monitors alerts and triages','read,escalate'),
('SOC Level 2','Deep dive investigation','read,write,analyze'),
('Forensic Analyst','Evidence collection and analysis','read,collect,analyze'),
('Threat Hunter','Proactive threat detection','read,query,hunt'),
('Incident Commander','Leads major incident response','all,command'),
('CISO','Strategic security oversight','read,approve,report'),
('Legal Counsel','Legal and compliance review','read,legal_review'),
('PR Manager','Communications handling','read,comms_write'),
('System Owner','Technical system responsibility','read,technical_approve'),
('Network Admin','Network infrastructure access','read,network_config'),
('Security Architect','Security design review','read,design_approve'),
('Data Protection Officer','GDPR compliance oversight','read,compliance_check'),
('Third Party Liaison','External coordination','read,external_comms'),
('Backup Operator','Backup and recovery operations','read,backup_ops'),
('Read Only','View-only access for stakeholders','read');

-- -----------------------------------------------
-- User Accounts
-- -----------------------------------------------
INSERT INTO UserAccount (role_id, username, email, is_active, last_login) VALUES
(1,'analyst1','analyst1@ims.com',TRUE,'2024-10-01 10:00:00'),
(2,'responder1','responder1@ims.com',TRUE,'2024-10-03 12:00:00'),
(2,'responder2','responder2@ims.com',TRUE,'2024-10-04 08:45:00'),
(3,'manager1','manager1@ims.com',TRUE,'2024-09-29 09:15:00'),
(4,'auditor1','auditor1@ims.com',TRUE,'2024-10-02 16:20:00'),
(5,'admin','admin@ims.com',TRUE,'2024-10-06 18:00:00'),
(1,'analyst2','analyst2@ims.com',TRUE,'2024-10-07 11:30:00'),
(2,'responder3','responder3@ims.com',TRUE,'2024-10-08 14:40:00'),
(3,'manager2','manager2@ims.com',TRUE,'2024-09-28 09:00:00'),
(4,'auditor2','auditor2@ims.com',TRUE,'2024-10-01 13:15:00'),
(6,'soc1','soc1@ims.com',TRUE,'2024-10-09 08:30:00'),
(7,'soc2','soc2@ims.com',TRUE,'2024-10-10 10:20:00'),
(8,'forensic1','forensic1@ims.com',TRUE,'2024-10-11 14:15:00'),
(9,'hunter1','hunter1@ims.com',TRUE,'2024-10-12 09:45:00'),
(10,'commander1','commander1@ims.com',TRUE,'2024-10-13 16:30:00'),
(11,'ciso','ciso@ims.com',TRUE,'2024-10-14 11:00:00'),
(12,'legal1','legal1@ims.com',TRUE,'2024-10-15 15:20:00'),
(13,'pr1','pr1@ims.com',TRUE,'2024-10-16 10:10:00'),
(14,'sysowner1','sysowner1@ims.com',TRUE,'2024-10-17 13:40:00'),
(15,'netadmin1','netadmin1@ims.com',TRUE,'2024-10-18 08:50:00');

-- -----------------------------------------------
-- Audit Logs
-- -----------------------------------------------
INSERT INTO AuditLog (case_id, user_id, action_taken, result, log_hash) VALUES
(1,1,'Investigated portal breach','SQL vuln confirmed','a1f3d45e5a4...'),
(2,2,'Isolated infected host','Containment successful','b2a7f98f3b3...'),
(3,1,'Reviewed phishing headers','Spoof domain verified','c9a0f22a0ff...'),
(4,3,'Ran YARA scan on update','Malware signature match','d6b99f3e1a2...'),
(5,2,'Password rotation initiated','Completed','e3f9b0caa1a...'),
(6,8,'DDoS mitigation applied','Rate limit OK','f4a7d81e44c...'),
(7,1,'API abuse logged','Request throttled','a9c3f16d6a1...'),
(8,4,'Checked insider account','Suspicious downloads','b7e1d91b7b9...'),
(9,5,'Reviewed network alerts','Phish redirect identified','c2d87e2a3a9...'),
(10,9,'APT beaconing verified','IOC correlation found','d1a9f8a5b7c...'),
(11,6,'Booking fraud detected','Transaction rollback','e8b7c9a2d4f...'),
(12,7,'Research data audit','Exfiltration confirmed','f9c8d7e3a5b...'),
(13,8,'Ransomware analysis','Encryption key found','a2b3c4d5e6f...'),
(14,9,'SWIFT log review','Fraudulent transfers','b3c4d5e6f7a...'),
(15,10,'Port system restore','Operations resumed','c4d5e6f7a8b...'),
(16,11,'SCADA forensics','Backdoor identified','d5e6f7a8b9c...'),
(17,12,'Physical access review','Unauthorized entry','e6f7a8b9c0d...'),
(18,13,'GPS log analysis','Spoofing detected','f7a8b9c0d1e...'),
(19,14,'Wallet security audit','Private keys compromised','a8b9c0d1e2f...'),
(20,15,'Patent document trace','Leak source identified','b9c0d1e2f3a...');

-- -----------------------------------------------
-- Actions Taken
-- -----------------------------------------------
INSERT INTO ActionsTaken (case_id, user_id, response_type, response_time, effectiveness_rating) VALUES
(1,2,'SQL Patch','00:30',8),
(2,2,'System Restore','02:00',9),
(3,8,'Mail Filter Rule','01:10',7),
(4,3,'App Reinstall','00:45',8),
(5,2,'Credential Reset','00:25',9),
(6,8,'Firewall Block','00:20',7),
(7,2,'API Hardening','00:50',6),
(8,4,'Access Revoke','00:30',8),
(9,1,'Email Alert','00:40',6),
(10,9,'Host Isolation','01:15',9),
(11,10,'Transaction Reversal','00:35',8),
(12,11,'Data Backup Restore','03:15',7),
(13,12,'Ransomware Decryption','04:30',6),
(14,13,'SWIFT Recall','01:20',8),
(15,14,'System Rebuild','02:45',7),
(16,15,'Network Segmentation','01:10',9),
(17,16,'Physical Security Upgrade','08:00',8),
(18,17,'Navigation Reset','00:50',7),
(19,18,'Wallet Migration','02:30',8),
(20,19,'Document Takedown','01:45',7);

-- -----------------------------------------------
-- Attack Vectors
-- -----------------------------------------------
INSERT INTO AttackVector (case_id, vector_type, delivery_method, exploit_mechanism, initial_access_timestamp) VALUES
(1,'Web Exploit','SQL Injection','Form input vulnerability','2024-09-18 10:10:00'),
(2,'Ransomware','Email Attachment','Malicious executable','2024-10-05 08:20:00'),
(3,'Phishing','Mass Email','Credential theft','2024-08-23 09:00:00'),
(4,'Trojan','Software Update','Embedded payload','2024-09-11 11:30:00'),
(5,'Credential Theft','Remote Login','Brute-force','2024-07-02 05:10:00'),
(6,'DDoS','Botnet Traffic','UDP Flood','2024-08-15 12:30:00'),
(7,'API Abuse','HTTP Enumeration','Parameter fuzzing','2024-09-30 14:00:00'),
(8,'Insider Threat','Manual Copy','Data exfiltration','2024-08-20 16:45:00'),
(9,'Phishing','Email Link','Fake website','2024-10-01 10:30:00'),
(10,'Malware','USB Drop','Autorun script','2024-09-25 09:50:00'),
(11,'Business Logic Flaw','Web Application','Ticket manipulation','2024-10-10 13:20:00'),
(12,'Data Theft','Compromised Account','SSH key exposure','2024-09-05 22:15:00'),
(13,'Ransomware','RDP Brute Force','Remote desktop access','2024-08-28 03:45:00'),
(14,'Banking Trojan','Watering Hole','SWIFT Alliance access','2024-10-12 09:30:00'),
(15,'Malware','Supply Chain','Compromised vendor software','2024-09-15 14:10:00'),
(16,'ICS Attack','VPN Compromise','SCADA protocol abuse','2024-10-08 07:25:00'),
(17,'Physical Intrusion','Tailgating','Server room access','2024-09-22 18:30:00'),
(18,'GPS Spoofing','Radio Signal','Navigation system manipulation','2024-10-03 12:40:00'),
(19,'Cryptojacking','Compromised Node','Private key theft','2024-09-28 20:15:00'),
(20,'Data Leak','Cloud Misconfiguration','S3 bucket exposure','2024-10-15 11:05:00');

-- -----------------------------------------------
-- Evidence Artifacts
-- -----------------------------------------------
INSERT INTO EvidenceArtifact (case_id, file_name, file_hash, encryption_algorithm, first_captured) VALUES
(1,'login_portal_dump.sql','a3f45d9...', 'AES-256','2024-09-18 14:00:00'),
(2,'locked_files.zip','b8f9d2a...', 'RSA','2024-10-05 10:30:00'),
(3,'phish_mail.eml','c1d9f3b...', 'None','2024-08-23 10:00:00'),
(4,'mal_update.bin','d2e8a4a...', 'SHA256','2024-09-11 12:10:00'),
(5,'system_logs.txt','e3f2b7c...', 'AES-128','2024-07-02 06:00:00'),
(6,'ddos_trace.pcap','f4a9e1d...', 'None','2024-08-15 13:10:00'),
(7,'api_log.json','a6b8f1e...', 'None','2024-09-30 15:00:00'),
(8,'leak_report.pdf','b5c9d3f...', 'AES-256','2024-08-20 17:00:00'),
(9,'fake_ticket_url.txt','c8d9a7b...', 'None','2024-10-01 11:10:00'),
(10,'apt_payload.exe','d3f7e4a...', 'RSA','2024-09-25 11:30:00'),
(11,'fraud_tickets.csv','e4f8a5b...', 'AES-256','2024-10-10 15:30:00'),
(12,'research_data.7z','f5a9b6c...', 'RSA','2024-09-05 23:45:00'),
(13,'encrypted_files.log','a6b0c7d...', 'AES-128','2024-08-28 08:20:00'),
(14,'swift_logs.dat','b7c1d8e...', 'SHA256','2024-10-12 12:15:00'),
(15,'port_operations.db','c8d2e9f...', 'None','2024-09-15 16:40:00'),
(16,'scada_traffic.pcap','d9e3f0a...', 'AES-256','2024-10-08 10:25:00'),
(17,'camera_footage.mp4','e0f4a1b...', 'None','2024-09-22 21:10:00'),
(18,'gps_logs.bin','f1a5b2c...', 'RSA','2024-10-03 14:50:00'),
(19,'wallet_keys.backup','a2b6c3d...', 'AES-256','2024-09-28 22:05:00'),
(20,'cloud_config.json','b3c7d4e...', 'None','2024-10-15 13:20:00');