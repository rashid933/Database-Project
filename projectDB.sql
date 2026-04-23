CREATE DATABASE PetAdoptionSystem;
USE PetAdoptionSystem;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255),
    registration_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE Shelters (
    shelter_id INT PRIMARY KEY AUTO_INCREMENT,
    shelter_name VARCHAR(100) NOT NULL,
    location VARCHAR(255),
    contact_number VARCHAR(15),
    capacity INT
);

CREATE TABLE Pets (
    pet_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    species VARCHAR(50),
    breed VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    color VARCHAR(50),
    health_status VARCHAR(100),
    adoption_status VARCHAR(50) DEFAULT 'Available',
    shelter_id INT,
    FOREIGN KEY (shelter_id) REFERENCES Shelters(shelter_id)
);

CREATE TABLE Adoption_Requests (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    pet_id INT NOT NULL,
    request_date DATE DEFAULT (CURRENT_DATE),
    status VARCHAR(50) DEFAULT 'Pending',
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (pet_id) REFERENCES Pets(pet_id)
);
CREATE TABLE Adoption_History (
    adoption_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    pet_id INT NOT NULL,
    adoption_date DATE DEFAULT (CURRENT_DATE),
    adoption_fee INT,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (pet_id) REFERENCES Pets(pet_id)
);

-- Users insert karo
INSERT INTO Users (name, email, phone, address, registration_date) VALUES
('Ali Ahmed', 'ali@gmail.com', '03001234567', 'Karachi', '2024-01-10'),
('Sara Khan', 'sara@gmail.com', '03111234567', 'Lahore', '2024-02-15'),
('Bilal Raza', 'bilal@gmail.com', '03211234567', 'Islamabad', '2024-03-20');

-- Shelters insert karo
INSERT INTO Shelters (shelter_name, location, contact_number, capacity) VALUES
('Happy Paws Shelter', 'Karachi', '02112345678', 50),
('Animal Care Center', 'Lahore', '04212345678', 30),
('Safe Haven', 'Islamabad', '05112345678', 40);

-- Pets insert karo
INSERT INTO Pets (name, species, breed, age, gender, color, health_status, adoption_status, shelter_id) VALUES
('Bruno', 'Dog', 'Labrador', 3, 'Male', 'Brown', 'Healthy', 'Available', 1),
('Mimi', 'Cat', 'Persian', 2, 'Female', 'White', 'Healthy', 'Available', 2),
('Rocky', 'Dog', 'German Shepherd', 4, 'Male', 'Black', 'Vaccinated', 'Adopted', 1),
('Coco', 'Cat', 'Siamese', 1, 'Female', 'Cream', 'Healthy', 'Available', 3);

-- Adoption Requests insert karo
INSERT INTO Adoption_Requests (user_id, pet_id, request_date, status) VALUES
(1, 1, '2024-04-01', 'Pending'),
(2, 2, '2024-04-05', 'Approved'),
(3, 4, '2024-04-10', 'Pending');

-- Adoption History insert karo
INSERT INTO Adoption_History (user_id, pet_id, adoption_date, adoption_fee) VALUES
(2, 3, '2024-03-15', 5000),
(1, 2, '2024-04-06', 3000);

-- Saray available pets dekho
SELECT * FROM Pets WHERE adoption_status = 'Available';

-- Kisi user ki requests dekho
SELECT u.name, p.name AS pet_name, ar.status
FROM Adoption_Requests ar
JOIN Users u ON ar.user_id = u.user_id
JOIN Pets p ON ar.pet_id = p.pet_id;

-- Adoption history with user and pet names
SELECT u.name AS adopter, p.name AS pet, ah.adoption_date, ah.adoption_fee
FROM Adoption_History ah
JOIN Users u ON ah.user_id = u.user_id
JOIN Pets p ON ah.pet_id = p.pet_id;

-- Har shelter mein kitne pets hain
SELECT s.shelter_name, COUNT(p.pet_id) AS total_pets
FROM Shelters s
LEFT JOIN Pets p ON s.shelter_id = p.shelter_id
GROUP BY s.shelter_name;
