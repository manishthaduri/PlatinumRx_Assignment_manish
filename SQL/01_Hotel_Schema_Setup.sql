-- 1. CREATE ALL 4 TABLES
CREATE TABLE users (
    userid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phonenumber VARCHAR(20),
    mailid VARCHAR(100),
    billingaddress TEXT
);

CREATE TABLE bookings (
    bookingid VARCHAR(50) PRIMARY KEY,
    bookingdate DATE,
    roomno VARCHAR(50),
    userid VARCHAR(50),
    FOREIGN KEY (userid) REFERENCES users(userid)
);

CREATE TABLE items (
    itemid VARCHAR(50) PRIMARY KEY,
    itemname VARCHAR(100),
    itemrate DECIMAL(10,2)
);

CREATE TABLE bookingcommercials (
    id VARCHAR(50) PRIMARY KEY,
    bookingid VARCHAR(50),
    billid VARCHAR(50),
    billdate DATE,
    itemid VARCHAR(50),
    itemquantity DECIMAL(10,2),
    FOREIGN KEY (bookingid) REFERENCES bookings(bookingid),
    FOREIGN KEY (itemid) REFERENCES items(itemid)
);

-------------------------------------------------------------
-- 2. INSERT SAMPLE DATA INTO THE TABLES
-------------------------------------------------------------


INSERT INTO users VALUES 
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXXX', 'john.doe@example.co', '123 Main St'),
('usr-11aa-221b', 'Emma Watson', '9876543210', 'emma.w@example.com', '45 Baker Street'),
('usr-22bb-332c', 'Michael Smith', '9123456780', 'mike.smith@example.com', '78 Green Avenue'),
('usr-33cc-443d', 'Sophia Johnson', '9988776655', 'sophia.j@example.com', 'Lake View Colony'),
('usr-44dd-554e', 'David Miller', '9012345678', 'david.m@example.com', 'Hilltop Residency'),
('usr-55ee-665f', 'Olivia Brown', '9090909090', 'olivia.b@example.com', 'Sunshine Apartments');

-------------------------------------------------------------


INSERT INTO bookings VALUES 
('bk-09f3e-95hj', '2021-09-23', '73648', '21wrcxuy-67erfn'),
('bk-a1b2c-001x', '2021-10-05', '42001', 'usr-11aa-221b'),
('bk-b2c3d-002y', '2021-11-12', '53012', 'usr-22bb-332c'),
('bk-c3d4e-003z', '2022-01-09', '67890', 'usr-33cc-443d'),
('bk-d4e5f-004p', '2022-02-18', '55991', 'usr-44dd-554e'),
('bk-e5f6g-005q', '2022-03-22', '60123', 'usr-55ee-665f');



INSERT INTO items VALUES 
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8', 'Mix Veg', 89),
('itm-bb12-cc34', 'Paneer Butter Masala', 150),
('itm-cc23-dd45', 'Dal Tadka', 120),
('itm-dd34-ee56', 'Jeera Rice', 90),
('itm-ee45-ff67', 'Chapathi', 12),
('itm-ff56-gg78', 'Chicken Curry', 220);

-------------------------------------------------------------


INSERT INTO bookingcommercials VALUES 
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23', 'itm-a9e8-q8fu', 3),

('bc-11aa-22bb', 'bk-a1b2c-001x', 'bl-1001-aa22', '2021-10-05', 'itm-a07vh-aer8', 2),
('bc-22bb-33cc', 'bk-b2c3d-002y', 'bl-1002-bb33', '2021-11-12', 'itm-bb12-cc34', 1),
('bc-33cc-44dd', 'bk-c3d4e-003z', 'bl-1003-cc44', '2022-01-09', 'itm-dd34-ee56', 4),
('bc-44dd-55ee', 'bk-d4e5f-004p', 'bl-1004-dd55', '2022-02-18', 'itm-cc23-dd45', 2),
('bc-55ee-66ff', 'bk-e5f6g-005q', 'bl-1005-ee66', '2022-03-22', 'itm-ff56-gg78', 1);
