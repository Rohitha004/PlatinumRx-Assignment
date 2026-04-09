CREATE TABLE users (
  user_id VARCHAR(50) PRIMARY KEY,
  name VARCHAR(100),
  phone_number VARCHAR(20),
  mail_id VARCHAR(100),
  billing_address VARCHAR(200)
);
CREATE TABLE items (
  item_id VARCHAR(50) PRIMARY KEY,
  item_name VARCHAR(100),
  item_rate DECIMAL(10,2)
);
CREATE TABLE bookings (
  booking_id VARCHAR(50) PRIMARY KEY,
  booking_date DATETIME,
  room_no VARCHAR(50),
  user_id VARCHAR(50)
);
CREATE TABLE booking_commercials (
  id VARCHAR(50) PRIMARY KEY,
  booking_id VARCHAR(50),
  bill_id VARCHAR(50),
  bill_date DATETIME,
  item_id VARCHAR(50),
  item_quantity DECIMAL(10,2)
);
INSERT INTO users VALUES
('user-001','John Doe','9700000001','john@ex.com','XX Street'),
('user-002','Jane Smith','9700000002','jane@ex.com','YY Street');
INSERT INTO items VALUES
('itm-001','Tawa Paratha',18),
('itm-002','Mix Veg',89),
('itm-003','Dal Makhani',120),
('itm-004','Paneer Butter Masala',150),
('itm-005','Naan',25);
INSERT INTO bookings VALUES
('bk-001','2021-09-23 07:36:48','rm-001','user-001'),
('bk-002','2021-11-05 10:00:00','rm-002','user-001'),
('bk-003','2021-11-12 11:00:00','rm-003','user-002'),
('bk-004','2021-10-03 09:00:00','rm-004','user-001'),
('bk-005','2021-12-01 08:00:00','rm-005','user-002');
INSERT INTO booking_commercials VALUES
('bc-001','bk-001','bl-001','2021-09-23 12:00:00','itm-001',3),
('bc-002','bk-001','bl-001','2021-09-23 12:00:00','itm-002',1),
('bc-003','bk-002','bl-002','2021-11-05 13:00:00','itm-004',5),
('bc-004','bk-002','bl-002','2021-11-05 13:00:00','itm-002',3),
('bc-005','bk-003','bl-003','2021-11-12 14:00:00','itm-003',8),
('bc-006','bk-003','bl-003','2021-11-12 14:00:00','itm-005',10),
('bc-007','bk-004','bl-004','2021-10-03 10:00:00','itm-004',4),
('bc-008','bk-004','bl-004','2021-10-03 10:00:00','itm-003',6),
('bc-009','bk-005','bl-005','2021-12-01 11:00:00','itm-001',10),
('bc-010','bk-005','bl-005','2021-12-01 11:00:00','itm-002',7);