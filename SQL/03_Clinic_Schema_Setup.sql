CREATE DATABASE clinic_management;
USE clinic_management;

--------------------------------------------------
-- CLINICS
--------------------------------------------------
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

--------------------------------------------------
-- CUSTOMERS
--------------------------------------------------
CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

--------------------------------------------------
-- CLINIC SALES
--------------------------------------------------
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

--------------------------------------------------
-- EXPENSES
--------------------------------------------------
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);


--------------------------------------------------
-- CLINICS
--------------------------------------------------
INSERT INTO clinics VALUES
('cnc-0100001', 'XYZ Clinic', 'lorem', 'ipsum', 'india'),
('cnc-0100002', 'ABC Clinic', 'lorem', 'ipsum', 'india'),
('cnc-0100003', 'HealthCare Plus', 'metro', 'delta', 'india'),
('cnc-0100004', 'Wellness Center', 'metro', 'delta', 'india');

--------------------------------------------------
-- CUSTOMERS
--------------------------------------------------
INSERT INTO customer VALUES
('bk-09f3e-95hj', 'Jon Doe', '97XXXXXXXX'),
('bk-11aa2-bb33', 'Alice Smith', '98XXXXXXXX'),
('bk-22bb3-cc44', 'Bob Brown', '99XXXXXXXX'),
('bk-33cc4-dd55', 'David Lee', '96XXXXXXXX');

--------------------------------------------------
-- CLINIC SALES
--------------------------------------------------
INSERT INTO clinic_sales VALUES

-- September
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'online'),
('ord-00100-00101', 'bk-11aa2-bb33', 'cnc-0100002', 15000, '2021-09-25 10:00:00', 'offline'),

-- October
('ord-00100-00102', 'bk-22bb3-cc44', 'cnc-0100001', 30000, '2021-10-05 11:30:00', 'online'),
('ord-00100-00103', 'bk-09f3e-95hj', 'cnc-0100003', 12000, '2021-10-10 09:15:00', 'partner'),
('ord-00100-00104', 'bk-33cc4-dd55', 'cnc-0100002', 18000, '2021-10-18 14:45:00', 'online'),

-- November
('ord-00100-00105', 'bk-11aa2-bb33', 'cnc-0100003', 22000, '2021-11-05 16:00:00', 'offline'),
('ord-00100-00106', 'bk-22bb3-cc44', 'cnc-0100004', 27000, '2021-11-12 18:30:00', 'online'),
('ord-00100-00107', 'bk-33cc4-dd55', 'cnc-0100001', 35000, '2021-11-20 20:00:00', 'partner');

--------------------------------------------------
-- EXPENSES
--------------------------------------------------
INSERT INTO expenses VALUES

-- September
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100002', 'maintenance', 1200, '2021-09-25 08:00:00'),

-- October
('exp-0100-00102', 'cnc-0100001', 'staff salary', 8000, '2021-10-05 09:00:00'),
('exp-0100-00103', 'cnc-0100003', 'equipment', 5000, '2021-10-12 11:00:00'),
('exp-0100-00104', 'cnc-0100002', 'utilities', 3000, '2021-10-18 13:00:00'),

-- November
('exp-0100-00105', 'cnc-0100003', 'rent', 7000, '2021-11-05 10:00:00'),
('exp-0100-00106', 'cnc-0100004', 'staff salary', 9000, '2021-11-12 12:00:00'),
('exp-0100-00107', 'cnc-0100001', 'equipment repair', 4000, '2021-11-20 15:00:00');