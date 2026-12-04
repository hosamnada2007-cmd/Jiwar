DROP DATABASE IF EXISTS jiwar;
CREATE DATABASE jiwar CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE jiwar;
-- 1.user table

CREATE TABLE user (
id INT AUTO_INCREMENT PRIMARY KEY,
full_name VARCHAR(100) NOT NULL,
phone VARCHAR(15) NOT NULL UNIQUE,
governorate VARCHAR(50) NOT NULL,
city VARCHAR(50) NOT NULL,
`role` ENUM('user','volunteer' , 'admin') NOT NULL DEFAULT 'user',
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
password_hash VARCHAR(255) NOT NULL 
);

-- 2.skill table

CREATE TABLE skill (
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL UNIQUE
);

-- 3.volunteer table

CREATE TABLE volunteer (
user_id INT PRIMARY KEY,
date_of_birth DATE NOT NULL,
qualification VARCHAR(100) NOT NULL,
institution VARCHAR(150) NOT NULL,
certificate_image VARCHAR(255) NOT NULL,
verification_status ENUM('pending' , 'approved' , 'rejected') NOT NULL DEFAULT 'pending',
rejection_reason TEXT NULL,
lng DECIMAL(10,8) NULL,
lat DECIMAL(10,8) NULL,
FOREIGN KEY (user_id) REFERENCES `user`(id) ON DELETE CASCADE 
);

-- 4.emergency_type table

CREATE TABLE emergency_type (
id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL UNIQUE,
skill_id INT NOT NULL,
FOREIGN KEY (skill_id) REFERENCES skill(id)
);








