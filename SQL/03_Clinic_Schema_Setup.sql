-- =========================================================
-- 1. CREATE TABLES
-- =========================================================

CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinicname VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinicsales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    saleschannel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(200),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- =========================================================
-- 2. INSERT SAMPLE DATA
-- =========================================================


INSERT INTO clinics VALUES
('cnc-0100001', 'XYZ Clinic', 'lorem ipsum', 'state1', 'country1'),
('cnc-0100002', 'Sunrise Health', 'Mumbai', 'Maharashtra', 'India'),
('cnc-0100003', 'Care & Cure Clinic', 'Bengaluru', 'Karnataka', 'India'),
('cnc-0100004', 'HealthyLife Center', 'Hyderabad', 'Telangana', 'India'),
('cnc-0100005', 'City Wellness Clinic', 'Delhi', 'Delhi', 'India'),
('cnc-0100006', 'Global Medical Hub', 'Chennai', 'Tamil Nadu', 'India');


INSERT INTO customer VALUES
('bk-09f3e-95hj', 'Jon Doe', '97XXXXXXX'),
('cust-001', 'Emma Watson', '9876543210'),
('cust-002', 'Michael Smith', '9123456780'),
('cust-003', 'Sophia Johnson', '9988776655'),
('cust-004', 'David Miller', '9012345678'),
('cust-005', 'Olivia Brown', '9090909090');


INSERT INTO clinicsales VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'sodat'),
('ord-00100-00101', 'cust-001', 'cnc-0100002', 4599, '2021-10-10 10:15:30', 'web'),
('ord-00100-00102', 'cust-002', 'cnc-0100003', 2999, '2021-11-02 14:22:10', 'direct'),
('ord-00100-00103', 'cust-003', 'cnc-0100004', 7999, '2021-12-15 09:12:45', 'app'),
('ord-00100-00104', 'cust-004', 'cnc-0100005', 1500, '2022-01-05 16:40:20', 'web'),
('ord-00100-00105', 'cust-005', 'cnc-0100006', 9999, '2022-02-20 18:50:55', 'direct');


INSERT INTO expenses VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100002', 'clinic cleaning materials', 899, '2021-10-01 08:20:10'),
('exp-0100-00102', 'cnc-0100003', 'electricity bill', 2400, '2021-11-11 12:15:55'),
('exp-0100-00103', 'cnc-0100004', 'medical equipment service', 1200, '2021-12-05 09:55:32'),
('exp-0100-00104', 'cnc-0100005', 'staff refreshments', 650, '2022-01-10 14:40:00'),
('exp-0100-00105', 'cnc-0100006', 'pharmacy restock', 3200, '2022-02-18 11:10:22');
