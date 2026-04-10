-- ============================================
-- CAR RENTAL DATABASE SCHEMA
-- Run this in MySQL Workbench to set up the DB
-- ============================================

CREATE DATABASE IF NOT EXISTS car_rental;
USE car_rental;

-- Users table
CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  phone VARCHAR(15),
  address TEXT,
  gender ENUM('male', 'female', 'other'),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Car categories
CREATE TABLE IF NOT EXISTS categories (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  description TEXT,
  icon VARCHAR(50)
);

-- Cars table
CREATE TABLE IF NOT EXISTS cars (
  id INT AUTO_INCREMENT PRIMARY KEY,
  brand VARCHAR(50) NOT NULL,
  model VARCHAR(100) NOT NULL,
  category_id INT,
  year INT,
  color VARCHAR(30),
  seats INT DEFAULT 5,
  fuel_type ENUM('petrol', 'diesel', 'electric', 'hybrid') DEFAULT 'petrol',
  transmission ENUM('manual', 'automatic') DEFAULT 'automatic',
  features TEXT,
  image_url VARCHAR(255),
  price_per_hour DECIMAL(10,2) NOT NULL,
  price_6hours DECIMAL(10,2) NOT NULL,
  price_12hours DECIMAL(10,2) NOT NULL,
  price_per_day DECIMAL(10,2) NOT NULL,
  contact_name VARCHAR(100),
  contact_phone VARCHAR(15),
  contact_email VARCHAR(100),
  available BOOLEAN DEFAULT TRUE,
  FOREIGN KEY (category_id) REFERENCES categories(id)
);

-- Bookings table
CREATE TABLE IF NOT EXISTS bookings (
  id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT NOT NULL,
  car_id INT NOT NULL,
  rental_type ENUM('1hour', '6hours', '12hours', '1day', 'custom') DEFAULT '1day',
  start_date DATETIME NOT NULL,
  end_date DATETIME NOT NULL,
  total_price DECIMAL(10,2),
  status ENUM('pending', 'confirmed', 'cancelled', 'completed') DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (car_id) REFERENCES cars(id)
);

-- Contact messages
CREATE TABLE IF NOT EXISTS contact_messages (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- SEED DATA
-- ============================================

INSERT INTO categories (name, description, icon) VALUES
('SUV', 'Sport Utility Vehicles for adventure and comfort', 'fa-truck-suv'),
('Luxury', 'Premium luxury vehicles for elite experiences', 'fa-crown'),
('Branded', 'Top international brand vehicles', 'fa-star'),
('Economy', 'Affordable and fuel efficient cars', 'fa-leaf'),
('Sports', 'High performance sports cars', 'fa-bolt');

INSERT INTO cars (brand, model, category_id, year, color, seats, fuel_type, transmission, features, image_url, price_per_hour, price_6hours, price_12hours, price_per_day, contact_name, contact_phone, contact_email) VALUES

('BMW', 'X5 xDrive40i', 1, 2024, 'Mineral White', 7, 'petrol', 'automatic', 'Panoramic Sunroof, Leather Seats, Harman Kardon Sound, 4WD, Adaptive Cruise Control, Heated Seats, 360 Camera', 'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800', 1800, 8500, 14000, 22000, 'Rajesh Kumar', '+91-9876543210', 'rajesh@luxurycars.com'),
('Mercedes', 'GLE 450', 1, 2024, 'Obsidian Black', 7, 'petrol', 'automatic', 'MBUX Infotainment, Burmester Sound, Airmatic Suspension, Heated/Ventilated Seats, Night Package, AMG Line', 'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800', 2000, 9500, 16000, 25000, 'Priya Sharma', '+91-9876543211', 'priya@luxurycars.com'),
('Toyota', 'Fortuner Legender', 1, 2024, 'Super White', 7, 'diesel', 'automatic', '4WD, 7 Seats, Touchscreen Infotainment, Wireless Charging, LED Headlights, Sunroof, Safety Sense', 'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=800', 900, 4500, 8000, 12000, 'Arun Singh', '+91-9876543212', 'arun@carrental.com'),
('Kia', 'Seltos HTX+', 1, 2024, 'Glacier White Pearl', 5, 'petrol', 'automatic', 'Panoramic Sunroof, Bose Sound System, 10.25" Touchscreen, ADAS, Ventilated Seats, 360 Camera', 'https://images.unsplash.com/photo-1609521263047-f8f205293f24?w=800', 700, 3500, 6000, 9500, 'Meena Patel', '+91-9876543213', 'meena@carrental.com'),
('Hyundai', 'Creta SX(O)', 1, 2024, 'Typhoon Silver', 5, 'petrol', 'automatic', 'ADAS, Panoramic Sunroof, Bose Sound, Ventilated Seats, Connected Car Tech, 360 View Camera', 'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=800', 650, 3200, 5500, 8500, 'Vikram Nair', '+91-9876543214', 'vikram@carrental.com'),
('Jeep', 'Wrangler Rubicon', 1, 2023, 'Firecracker Red', 5, 'petrol', 'manual', 'Off-Road 4x4, Removable Doors & Roof, Rock-Trac 4WD, Locking Differentials, Touchscreen, Alpine Sound', 'https://images.unsplash.com/photo-1533591169574-8cc73b23e8d8?w=800', 1200, 6000, 10000, 16000, 'Suresh Menon', '+91-9876543215', 'suresh@carrental.com'),

-- Luxury
('Rolls Royce', 'Ghost', 2, 2024, 'Arctic White', 4, 'petrol', 'automatic', 'Starlight Headliner, Bespoke Audio, Lambswool Floor Mats, Champagne Fridge, Rear Theatre, Spirit of Ecstasy', 'https://images.unsplash.com/photo-1563720360172-67b8f3dce741?w=800', 8000, 40000, 70000, 120000, 'Arjun Mehta', '+91-9876543216', 'arjun@elitecars.com'),
('Bentley', 'Continental GT', 2, 2024, 'Moroccan Blue', 4, 'petrol', 'automatic', 'Naim Audio, Rotating Display, Massaging Seats, Night Vision, Mulliner Spec, Diamond Knurling', 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800', 6000, 30000, 55000, 90000, 'Deepa Krishnan', '+91-9876543217', 'deepa@elitecars.com'),
('Lamborghini', 'Urus Performante', 2, 2024, 'Giallo Auge Yellow', 5, 'petrol', 'automatic', '666HP V8, Sport Exhaust, Carbon Fiber Package, ANIMA Driving Modes, Carbon Ceramic Brakes', 'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=800', 9000, 45000, 80000, 140000, 'Rahul Kapoor', '+91-9876543218', 'rahul@elitecars.com'),
('Porsche', 'Cayenne Turbo GT', 2, 2024, 'GT Silver', 5, 'petrol', 'automatic', '640HP, Sport Chrono Package, Burmester 3D Sound, PCCB Brakes, Matrix LED, Rear Axle Steering', 'https://images.unsplash.com/photo-1614162692292-7ac56d7f7f1e?w=800', 5000, 25000, 45000, 75000, 'Anita Verma', '+91-9876543219', 'anita@elitecars.com'),

-- Branded
('BMW', '5 Series 530d', 3, 2024, 'Carbon Black', 5, 'diesel', 'automatic', 'Live Cockpit Pro, Harman Kardon, Heated Seats, Driving Assistant Pro, Wireless CarPlay, Panoramic Roof', 'https://images.unsplash.com/photo-1520031441872-265e4ff70366?w=800', 2500, 12000, 20000, 32000, 'Kiran Bose', '+91-9876543220', 'kiran@brandcars.com'),
('Audi', 'A6 45 TFSI', 3, 2024, 'Mythos Black', 5, 'petrol', 'automatic', 'Virtual Cockpit Plus, Bang & Olufsen, Matrix LED, Quattro AWD, Massage Seats, MMI Navigation', 'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=800', 2800, 13500, 23000, 36000, 'Sanjay Rao', '+91-9876543221', 'sanjay@brandcars.com'),
('Mercedes', 'E-Class E200', 3, 2024, 'Selenite Grey', 5, 'petrol', 'automatic', 'MBUX with AI, Burmester Sound, Ambient Lighting 64 Colors, Driving Assistance Package, Panoramic Roof', 'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800', 2600, 12500, 22000, 34000, 'Neha Gupta', '+91-9876543222', 'neha@brandcars.com'),

-- Economy
('Maruti', 'Swift ZXi+', 4, 2024, 'Lucent Orange', 5, 'petrol', 'automatic', 'SmartPlay Pro Touchscreen, Suzuki Connect, Rear Camera, Auto AC, Wireless Charging', 'https://images.unsplash.com/photo-1609521263047-f8f205293f24?w=800', 300, 1500, 2500, 4000, 'Ravi Sharma', '+91-9876543223', 'ravi@economycars.com'),
('Hyundai', 'i20 Asta(O)', 4, 2024, 'Fiery Red', 5, 'petrol', 'automatic', 'Bose Sound, Sunroof, ADAS, Wireless Charging, BlueLink Connected Car, Air Purifier', 'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=800', 350, 1800, 3000, 4800, 'Pooja Iyer', '+91-9876543224', 'pooja@economycars.com'),
('Tata', 'Nexon EV Max', 4, 2023, 'Intensi-Teal', 5, 'electric', 'automatic', '437km Range, Fast Charging, Harman Sound, Panoramic Sunroof, iRA Connected Tech, ADAS', 'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=800', 400, 2000, 3500, 5500, 'Amit Kumar', '+91-9876543225', 'amit@economycars.com'),

-- Sports
('Ferrari', '488 GTB', 5, 2023, 'Rosso Corsa Red', 2, 'petrol', 'automatic', '660HP V8 Turbo, F1-Trac, E-Diff3, Carbon Fiber Body, Manettino Switch, Sport Exhaust', 'https://images.unsplash.com/photo-1592198084033-aade902d1aae?w=800', 10000, 50000, 90000, 160000, 'Lorenzo Bianchi', '+91-9876543226', 'lorenzo@sportscars.com'),
('McLaren', '720S Spider', 5, 2023, 'Papaya Spark', 2, 'petrol', 'automatic', '720HP Twin Turbo, Active Dynamics Panel, Electrochromic Roof, Proactive Chassis Control', 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800', 12000, 60000, 100000, 180000, 'James Wilson', '+91-9876543227', 'james@sportscars.com');
