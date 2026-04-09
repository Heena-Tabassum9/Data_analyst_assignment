CREATE DATABASE platinumrx;
USE platinumrx;
#CREATE TABLES
CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address TEXT
);
CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);
CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);
#INSERT DATA
INSERT INTO users VALUES
('U1', 'John Doe', '9876543210', 'john@example.com', 'Address 1'),
('U2', 'Alice', '9123456780', 'alice@example.com', 'Address 2'),
('U3', 'Bob', '9012345678', 'bob@example.com', 'Address 3'),
('U4', 'Emma', '9988776655', 'emma@example.com', 'Address 4'),
('U5', 'David', '8899776655', 'david@example.com', 'Address 5');

INSERT INTO bookings VALUES
('B1', '2021-10-05 09:00:00', 'R1', 'U1'),
('B2', '2021-10-20 14:00:00', 'R2', 'U2'),
('B3', '2021-11-10 10:00:00', 'R3', 'U3'),
('B4', '2021-11-15 12:00:00', 'R4', 'U4'),
('B5', '2021-11-25 18:00:00', 'R5', 'U5'),
('B6', '2021-12-05 11:00:00', 'R2', 'U1');

INSERT INTO items VALUES
('I1', 'Tawa Paratha', 18),
('I2', 'Mix Veg', 89),
('I3', 'Paneer Butter Masala', 150),
('I4', 'Rice', 60); 

INSERT INTO booking_commercials VALUES
('C1', 'B1', 'BL1', '2021-10-05 10:00:00', 'I1', 10),
('C2', 'B1', 'BL1', '2021-10-05 10:00:00', 'I2', 5),
('C3', 'B2', 'BL2', '2021-10-20 15:00:00', 'I3', 3),
('C4', 'B2', 'BL2', '2021-10-20 15:00:00', 'I4', 2),
('C5', 'B3', 'BL3', '2021-11-10 11:00:00', 'I1', 4),
('C6', 'B3', 'BL3', '2021-11-10 11:00:00', 'I3', 2),
('C7', 'B4', 'BL4', '2021-11-15 13:00:00', 'I2', 6),
('C8', 'B4', 'BL4', '2021-11-15 13:00:00', 'I4', 3),
('C9', 'B5', 'BL5', '2021-11-25 19:00:00', 'I3', 5),
('C10', 'B5', 'BL5', '2021-11-25 19:00:00', 'I1', 2),
('C11', 'B6', 'BL6', '2021-12-05 12:00:00', 'I2', 7),
('C12', 'B6', 'BL6', '2021-12-05 12:00:00', 'I4', 4);
UPDATE booking_commercials
SET item_quantity = 50
WHERE id = 'C1';

SELECT * FROM users;
SELECT * FROM bookings;
SELECT * FROM items;
SELECT * FROM booking_commercials;


