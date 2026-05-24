CREATE DATABASE hotel_db;
USE hotel_db;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  fullname VARCHAR(150)
);

CREATE TABLE rooms (
  id INT AUTO_INCREMENT PRIMARY KEY,
  room_number VARCHAR(20) NOT NULL UNIQUE,
  type VARCHAR(50),
  price DOUBLE,
  is_available BOOLEAN DEFAULT TRUE
);

CREATE TABLE bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_name VARCHAR(150) NOT NULL,
  user_email VARCHAR(150) NOT NULL,
  user_phone VARCHAR(50),
  room_id INT NOT NULL,
  checkin_date DATE,
  checkout_date DATE,
  booked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (room_id) REFERENCES rooms(id)
);

INSERT INTO users(username,password,fullname) VALUES
('admin','admin123','Admin User');

INSERT INTO rooms(room_number,type,price,is_available) VALUES
('101','Single',100.00,TRUE),
('102','Double',150.00,TRUE),
('103','Suite',300.00,TRUE);
