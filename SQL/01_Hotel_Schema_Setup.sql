CREATE DATABASE hotel_management;
USE hotel_management;

CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(15),
    mail_id VARCHAR(100),
    billing_address VARCHAR(255)
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(20),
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

-- USERS
INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn', 'John Doe', '97XXXXXXXX', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('22abcy-78ghij', 'Alice Smith', '98XXXXXXXX', 'alice@example.com', 'YY, Street Z, DEF City'),
('23pqrs-90klmn', 'Bob Brown', '99XXXXXXXX', 'bob@example.com', 'ZZ, Street A, GHI City');

--------------------------------------------------

-- ITEMS (same format as image)
INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18),
('itm-a07vh-aer8', 'Mix Veg', 89),
('itm-w978-23u4', 'Paneer Butter Masala', 150),
('itm-x123-abcd', 'Dal Fry', 120),
('itm-y456-efgh', 'Rice', 60);

--------------------------------------------------

-- BOOKINGS
INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-11aa2-bb33', '2021-10-05 10:00:00', 'rm-cde1-xyza', '22abcy-78ghij'),
('bk-22bb3-cc44', '2021-10-20 14:00:00', 'rm-fgh2-uvwx', '21wrcxuy-67erfn'),
('bk-33cc4-dd55', '2021-11-10 09:00:00', 'rm-jkl3-mnop', '23pqrs-90klmn'),
('bk-44dd5-ee66', '2021-11-18 18:30:00', 'rm-qrs4-tuvw', '22abcy-78ghij');

--------------------------------------------------

-- BOOKING COMMERCIALS (matched image + extended)
INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES

-- EXACT FROM IMAGE STYLE
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q304-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4', 'bk-09f3e-95hj', 'bl-34qhd-r7h8', '2021-09-23 12:05:37', 'itm-w978-23u4', 0.5),

-- OCTOBER DATA
('c101-aa11', 'bk-11aa2-bb33', 'bl-1111', '2021-10-05 11:00:00', 'itm-w978-23u4', 5),
('c102-aa12', 'bk-11aa2-bb33', 'bl-1111', '2021-10-05 11:00:00', 'itm-y456-efgh', 2),

('c103-bb21', 'bk-22bb3-cc44', 'bl-2222', '2021-10-20 15:00:00', 'itm-a07vh-aer8', 10),
('c104-bb22', 'bk-22bb3-cc44', 'bl-2222', '2021-10-20 15:00:00', 'itm-a9e8-q8fu', 20),
('c105-bb23', 'bk-22bb3-cc44', 'bl-2222', '2021-10-20 15:00:00', 'itm-x123-abcd', 3),

-- NOVEMBER DATA
('c106-cc31', 'bk-33cc4-dd55', 'bl-3333', '2021-11-10 10:00:00', 'itm-w978-23u4', 3),
('c107-cc32', 'bk-33cc4-dd55', 'bl-3333', '2021-11-10 10:00:00', 'itm-y456-efgh', 5),

('c108-dd41', 'bk-44dd5-ee66', 'bl-4444', '2021-11-18 19:00:00', 'itm-a07vh-aer8', 7),
('c109-dd42', 'bk-44dd5-ee66', 'bl-4444', '2021-11-18 19:00:00', 'itm-a9e8-q8fu', 10);