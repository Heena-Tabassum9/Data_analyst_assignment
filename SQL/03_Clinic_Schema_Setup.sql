-- CLINICS
CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

-- CUSTOMERS
CREATE TABLE customers (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(15)
);

-- CLINIC SALES
CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customers(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- EXPENSES
CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(100),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- INSERTING DATA INTO TABLES
INSERT INTO clinics VALUES
('C1', 'CityCare', 'Hyderabad', 'Telangana', 'India'),
('C2', 'HealthPlus', 'Mumbai', 'Maharashtra', 'India'),
('C3', 'MediLife', 'Bangalore', 'Karnataka', 'India'),
('C4', 'Wellness Hub', 'Chennai', 'Tamil Nadu', 'India');

INSERT INTO customers VALUES
('U1', 'John', '9876543210'),
('U2', 'Alice', '9123456780'),
('U3', 'Bob', '9012345678'),
('U4', 'Emma', '9988776655'),
('U5', 'David', '8899776655');

INSERT INTO clinic_sales VALUES
('O1', 'U1', 'C1', 2000, '2021-10-10 10:00:00', 'online'),
('O2', 'U2', 'C1', 3000, '2021-10-15 12:00:00', 'offline'),
('O3', 'U3', 'C2', 5000, '2021-11-05 14:00:00', 'online'),
('O4', 'U4', 'C2', 7000, '2021-11-20 16:00:00', 'offline'),
('O5', 'U5', 'C3', 4000, '2021-12-01 11:00:00', 'online'),
('O6', 'U1', 'C3', 6000, '2021-12-10 13:00:00', 'offline'),
('O7', 'U2', 'C4', 8000, '2021-11-25 17:00:00', 'online');

INSERT INTO expenses VALUES
('E1', 'C1', 'Supplies', 1000, '2021-10-10 09:00:00'),
('E2', 'C1', 'Maintenance', 500, '2021-10-15 11:00:00'),
('E3', 'C2', 'Equipment', 2000, '2021-11-05 13:00:00'),
('E4', 'C2', 'Staff', 3000, '2021-11-20 15:00:00'),
('E5', 'C3', 'Supplies', 1500, '2021-12-01 10:00:00'),
('E6', 'C3', 'Maintenance', 1000, '2021-12-10 12:00:00'),
('E7', 'C4', 'Equipment', 2500, '2021-11-25 16:00:00');

-- VIEW THE DATA
SELECT * FROM clinics;
SELECT * FROM customers;
SELECT * FROM clinic_sales;
SELECT * FROM expenses;

INSERT INTO clinics VALUES
('C5', 'CarePoint', 'Hyderabad', 'Telangana', 'India'),
('C6', 'LifeCare', 'Mumbai', 'Maharashtra', 'India');

INSERT INTO clinic_sales VALUES
('O8', 'U3', 'C5', 3000, '2021-11-12 10:00:00', 'online'),
('O9', 'U4', 'C6', 2000, '2021-11-18 11:00:00', 'offline');

INSERT INTO expenses VALUES
('E8', 'C5', 'Supplies', 2500, '2021-11-12 09:00:00'),
('E9', 'C6', 'Maintenance', 1500, '2021-11-18 10:00:00');

SELECT * FROM clinics;
SELECT * FROM customers;
SELECT * FROM clinic_sales;
SELECT * FROM expenses;