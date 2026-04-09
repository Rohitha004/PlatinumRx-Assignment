CREATE TABLE clinics (
  cid VARCHAR(50) PRIMARY KEY,
  clinic_name VARCHAR(100), city VARCHAR(100),
  state VARCHAR(100), country VARCHAR(100)
);
CREATE TABLE customer (
  uid VARCHAR(50) PRIMARY KEY,
  name VARCHAR(100), mobile VARCHAR(20)
);
CREATE TABLE clinic_sales (
  oid VARCHAR(50) PRIMARY KEY,
  uid VARCHAR(50), cid VARCHAR(50),
  amount DECIMAL(12,2), datetime DATETIME,
  sales_channel VARCHAR(50)
);
CREATE TABLE expenses (
  eid VARCHAR(50) PRIMARY KEY,
  cid VARCHAR(50), description VARCHAR(200),
  amount DECIMAL(12,2), datetime DATETIME
);
INSERT INTO clinics VALUES
('cnc-001','XYZ Clinic','Hyderabad','Telangana','India'),
('cnc-002','ABC Clinic','Mumbai','Maharashtra','India'),
('cnc-003','DEF Clinic','Hyderabad','Telangana','India');
INSERT INTO customer VALUES
('cust-001','Jon Doe','9700000001'),
('cust-002','Mary Jane','9700000002'),
('cust-003','Alice Roy','9700000003');
INSERT INTO clinic_sales VALUES
('ord-001','cust-001','cnc-001',24999,'2021-09-23 12:00:00','online'),
('ord-002','cust-002','cnc-001',15000,'2021-09-15 10:00:00','walk-in'),
('ord-003','cust-001','cnc-002',30000,'2021-10-05 11:00:00','online'),
('ord-004','cust-003','cnc-003',5000,'2021-10-10 09:00:00','referral'),
('ord-005','cust-002','cnc-002',20000,'2021-11-20 14:00:00','walk-in'),
('ord-006','cust-001','cnc-001',18000,'2021-11-25 16:00:00','online');
INSERT INTO expenses VALUES
('exp-001','cnc-001','supplies',557,'2021-09-23 07:00:00'),
('exp-002','cnc-001','salaries',12000,'2021-09-30 00:00:00'),
('exp-003','cnc-002','equipment',8000,'2021-10-01 00:00:00'),
('exp-004','cnc-003','medicines',3000,'2021-10-12 00:00:00'),
('exp-005','cnc-002','utilities',2000,'2021-11-01 00:00:00'),
('exp-006','cnc-001','cleaning',500,'2021-11-28 00:00:00');