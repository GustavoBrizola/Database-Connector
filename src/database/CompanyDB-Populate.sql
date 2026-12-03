USE CompanyDB;

-- Disable FK checks temporarily to allow bulk inserting without order friction
SET FOREIGN_KEY_CHECKS = 0;

-- =============================================
-- 1. POPULATE SECTORS (5 Sectors)
-- =============================================
INSERT INTO Sectors (SectorName, SectorDescription, IsActive, CreationDate, Note) VALUES 
('Technology', 'IT, Development, and Infrastructure', 1, '2020-01-15', 'Core business unit'),
('Human Resources', 'Employee relations and recruiting', 1, '2020-01-20', 'Internal operations'),
('Finance', 'Accounting, Tax, and Payroll', 1, '2020-02-01', 'Budget controlling'),
('Marketing', 'Sales, Branding, and PR', 1, '2020-03-01', 'Customer facing'),
('Operations', 'Logistics and Facilities', 1, '2020-03-10', 'Physical plant management');

-- =============================================
-- 2. POPULATE DIVISIONS (4 Divisions per Sector)
-- =============================================
-- Sector 1: Technology (IDs 1-4)
INSERT INTO Divisions (DivisionName, SectorID, IsActive, CreationDate, Note) VALUES
('Software Engineering', 1, 1, '2020-02-01', 'App Development'),
('QA & Testing', 1, 1, '2020-02-01', 'Quality Control'),
('DevOps', 1, 1, '2020-02-15', 'Cloud Infrastructure'),
('Tech Support', 1, 1, '2020-02-20', 'Internal Helpdesk');

-- Sector 2: HR (IDs 5-8)
INSERT INTO Divisions (DivisionName, SectorID, IsActive, CreationDate) VALUES
('Recruitment', 2, 1, '2020-02-05'),
('Benefits & Comp', 2, 1, '2020-02-05'),
('Training', 2, 1, '2020-03-01'),
('Employee Relations', 2, 1, '2020-03-01');

-- Sector 3: Finance (IDs 9-12)
INSERT INTO Divisions (DivisionName, SectorID, IsActive, CreationDate) VALUES
('Accounting', 3, 1, '2020-03-01'),
('Treasury', 3, 1, '2020-03-01'),
('Auditing', 3, 1, '2020-03-15'),
('Tax', 3, 1, '2020-03-15');

-- Sector 4: Marketing (IDs 13-16)
INSERT INTO Divisions (DivisionName, SectorID, IsActive, CreationDate) VALUES
('Digital Marketing', 4, 1, '2020-04-01'),
('Domestic Sales', 4, 1, '2020-04-01'),
('International Sales', 4, 1, '2020-04-10'),
('Branding', 4, 1, '2020-04-10');

-- Sector 5: Operations (IDs 17-20)
INSERT INTO Divisions (DivisionName, SectorID, IsActive, CreationDate) VALUES
('Logistics', 5, 1, '2020-04-15'),
('Procurement', 5, 1, '2020-04-15'),
('Security', 5, 1, '2020-05-01'),
('Facility Mgmt', 5, 1, '2020-05-01');

-- =============================================
-- 3. POPULATE CAREER (Jobs aligned with Divisions)
-- =============================================
INSERT INTO Career (JobName, JobDescription, Note) VALUES
('Software Engineer', 'Develops code', 'High priority'),
('QA Tester', 'Tests software', NULL),
('DevOps Engineer', 'Manages servers', NULL),
('Support Specialist', 'Fixes computers', NULL),
('Recruiter', 'Hires people', NULL),
('Benefits Manager', 'Manages insurance', NULL),
('Corporate Trainer', 'Teaches staff', NULL),
('HR Generalist', 'General duties', NULL),
('Accountant', 'Tracks money', NULL),
('Treasurer', 'Manages cash flow', NULL),
('Internal Auditor', 'Checks compliance', NULL),
('Tax Specialist', 'Files taxes', NULL),
('SEO Specialist', 'Optimizes web', NULL),
('Sales Rep', 'Sells products', 'Commission based'),
('Global Sales Rep', 'Sells internationally', 'Travel required'),
('Brand Manager', 'Designs logos', NULL),
('Logistics Coordinator', 'Ships goods', NULL),
('Buyer', 'Buys supplies', NULL),
('Security Officer', 'Guards building', NULL),
('Facility Manager', 'Fixes building', NULL),
('Intern', 'Learning position', 'Temporary contract');

-- =============================================
-- 4. POPULATE EMPLOYEES
-- Rules: 4 Employees per Division. 80 Total Regular.
-- Plus Interns distributed randomly.
-- =============================================

-- HELPER: Insert 4 employees for every division (1-20)
-- Using a stored procedure approach is complex in a simple script, 
-- so we use expanded values for clarity.

INSERT INTO Employees (FullName, DivisionID, JobID, IsIntern, IsActive, EmploymentDate) VALUES
-- Division 1 (Tech) - JobID 1
('John Doe', 1, 1, 0, 1, '2021-01-10'), ('Jane Smith', 1, 1, 0, 1, '2021-01-12'), ('Mike Ross', 1, 1, 0, 1, '2021-02-01'), ('Rachel Green', 1, 1, 0, 1, '2021-02-05'),
-- Division 2 (Tech) - JobID 2
('Harvey Specter', 2, 2, 0, 1, '2021-01-10'), ('Louis Litt', 2, 2, 0, 1, '2021-01-12'), ('Donna Paulsen', 2, 2, 0, 1, '2021-02-01'), ('Jessica Pearson', 2, 2, 0, 1, '2021-02-05'),
-- Division 3 (Tech) - JobID 3
('Dwight Schrute', 3, 3, 0, 1, '2021-03-01'), ('Jim Halpert', 3, 3, 0, 1, '2021-03-01'), ('Pam Beesly', 3, 3, 0, 1, '2021-03-05'), ('Stanley Hudson', 3, 3, 0, 1, '2021-03-05'),
-- Division 4 (Tech) - JobID 4
('Michael Scott', 4, 4, 0, 1, '2021-03-01'), ('Kevin Malone', 4, 4, 0, 1, '2021-03-01'), ('Angela Martin', 4, 4, 0, 1, '2021-03-05'), ('Oscar Martinez', 4, 4, 0, 1, '2021-03-05'),
-- Division 5 (HR) - JobID 5
('Walter White', 5, 5, 0, 1, '2021-04-01'), ('Jesse Pinkman', 5, 5, 0, 1, '2021-04-01'), ('Skyler White', 5, 5, 0, 1, '2021-04-05'), ('Hank Schrader', 5, 5, 0, 1, '2021-04-05'),
-- Division 6 (HR) - JobID 6
('Saul Goodman', 6, 6, 0, 1, '2021-04-01'), ('Kim Wexler', 6, 6, 0, 1, '2021-04-01'), ('Gustavo Fring', 6, 6, 0, 1, '2021-04-05'), ('Mike Ehrmantraut', 6, 6, 0, 1, '2021-04-05'),
-- Division 7 (HR) - JobID 7
('Tony Soprano', 7, 7, 0, 1, '2021-05-01'), ('Carmela Soprano', 7, 7, 0, 1, '2021-05-01'), ('Chris Moltisanti', 7, 7, 0, 1, '2021-05-05'), ('Paulie Gualtieri', 7, 7, 0, 1, '2021-05-05'),
-- Division 8 (HR) - JobID 8
('Silvio Dante', 8, 8, 0, 1, '2021-05-01'), ('Dr Melfi', 8, 8, 0, 1, '2021-05-01'), ('Meadow Soprano', 8, 8, 0, 1, '2021-05-05'), ('AJ Soprano', 8, 8, 0, 1, '2021-05-05'),
-- Division 9 (Finance) - JobID 9
('Tyrion Lannister', 9, 9, 0, 1, '2021-06-01'), ('Cersei Lannister', 9, 9, 0, 1, '2021-06-01'), ('Jaime Lannister', 9, 9, 0, 1, '2021-06-05'), ('Tywin Lannister', 9, 9, 0, 1, '2021-06-05'),
-- Division 10 (Finance) - JobID 10
('Jon Snow', 10, 10, 0, 1, '2021-06-01'), ('Sansa Stark', 10, 10, 0, 1, '2021-06-01'), ('Arya Stark', 10, 10, 0, 1, '2021-06-05'), ('Bran Stark', 10, 10, 0, 1, '2021-06-05'),
-- Division 11 (Finance) - JobID 11
('Daenerys Targaryen', 11, 11, 0, 1, '2021-07-01'), ('Jorah Mormont', 11, 11, 0, 1, '2021-07-01'), ('Missandei', 11, 11, 0, 1, '2021-07-05'), ('Grey Worm', 11, 11, 0, 1, '2021-07-05'),
-- Division 12 (Finance) - JobID 12
('Theon Greyjoy', 12, 12, 0, 1, '2021-07-01'), ('Yara Greyjoy', 12, 12, 0, 1, '2021-07-01'), ('Euron Greyjoy', 12, 12, 0, 1, '2021-07-05'), ('Brienne Tarth', 12, 12, 0, 1, '2021-07-05'),
-- Division 13 (Marketing) - JobID 13
('Sherlock Holmes', 13, 13, 0, 1, '2021-08-01'), ('John Watson', 13, 13, 0, 1, '2021-08-01'), ('Mrs Hudson', 13, 13, 0, 1, '2021-08-05'), ('Mycroft Holmes', 13, 13, 0, 1, '2021-08-05'),
-- Division 14 (Marketing) - JobID 14
('Harry Potter', 14, 14, 0, 1, '2021-08-01'), ('Hermione Granger', 14, 14, 0, 1, '2021-08-01'), ('Ron Weasley', 14, 14, 0, 1, '2021-08-05'), ('Draco Malfoy', 14, 14, 0, 1, '2021-08-05'),
-- Division 15 (Marketing) - JobID 15
('Albus Dumbledore', 15, 15, 0, 1, '2021-09-01'), ('Severus Snape', 15, 15, 0, 1, '2021-09-01'), ('Minerva McGonagall', 15, 15, 0, 1, '2021-09-05'), ('Rubeus Hagrid', 15, 15, 0, 1, '2021-09-05'),
-- Division 16 (Marketing) - JobID 16
('Frodo Baggins', 16, 16, 0, 1, '2021-09-01'), ('Samwise Gamgee', 16, 16, 0, 1, '2021-09-01'), ('Merry Brandybuck', 16, 16, 0, 1, '2021-09-05'), ('Pippin Took', 16, 16, 0, 1, '2021-09-05'),
-- Division 17 (Operations) - JobID 17
('Gandalf Grey', 17, 17, 0, 1, '2021-10-01'), ('Aragorn Elessar', 17, 17, 0, 1, '2021-10-01'), ('Legolas Greenleaf', 17, 17, 0, 1, '2021-10-05'), ('Gimli Gloin', 17, 17, 0, 1, '2021-10-05'),
-- Division 18 (Operations) - JobID 18
('Luke Skywalker', 18, 18, 0, 1, '2021-10-01'), ('Leia Organa', 18, 18, 0, 1, '2021-10-01'), ('Han Solo', 18, 18, 0, 1, '2021-10-05'), ('Chewbacca', 18, 18, 0, 1, '2021-10-05'),
-- Division 19 (Operations) - JobID 19
('Darth Vader', 19, 19, 0, 1, '2021-11-01'), ('Emperor Palpatine', 19, 19, 0, 1, '2021-11-01'), ('Grand Moff Tarkin', 19, 19, 0, 1, '2021-11-05'), ('Boba Fett', 19, 19, 0, 1, '2021-11-05'),
-- Division 20 (Operations) - JobID 20
('Bruce Wayne', 20, 20, 0, 1, '2021-11-01'), ('Alfred Pennyworth', 20, 20, 0, 1, '2021-11-01'), ('Dick Grayson', 20, 20, 0, 1, '2021-11-05'), ('Barbara Gordon', 20, 20, 0, 1, '2021-11-05');

-- INTERNS (Adding 5 Interns to satisfy "1 to 2 interns per Sector")
-- 1 for Tech, 1 for HR, 1 for Finance, 1 for Marketing, 1 for Ops
INSERT INTO Employees (FullName, DivisionID, JobID, IsIntern, IsActive, EmploymentDate) VALUES
('Intern Tech', 1, 21, 1, 1, '2022-01-01'), -- Sector 1
('Intern HR', 5, 21, 1, 1, '2022-01-01'),   -- Sector 2
('Intern Fin', 9, 21, 1, 1, '2022-01-01'),  -- Sector 3
('Intern Mkt', 13, 21, 1, 1, '2022-01-01'), -- Sector 4
('Intern Ops', 17, 21, 1, 1, '2022-01-01'); -- Sector 5


-- =============================================
-- 5. POPULATE EQUIPMENT
-- =============================================
/* LOGIC SUMMARY PER SECTOR:
   Regular Employees per Sector: 16 (4 divs * 4 emps)
   Interns per Sector: 1 (as added above)
   Total Humans per Sector: 17
   
   EQUIPMENT RULES:
   - 16 Regulars: 16 PC, 32 Monitor, 16 Webcam, 16 Headset, 16 Chair, 16 Desk
   - 1 Intern:    1 PC, 1 Monitor, 0 Webcam, 0 Headset, 1 Chair, 1 Desk
   
   TOTAL PER SECTOR TO INSERT:
   - Desktops: 17
   - Monitors: 33
   - Webcams: 16
   - Headsets: 16
   - Chairs: 17
   - Desks: 17
   - Optional: 1 Printer, 2 TVs (We will add these to every sector)
*/

-- SECTOR 1 EQUIPMENT (Technology)
INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice)
SELECT 'Dell Optiplex', 'Desktop', 'i7 16GB RAM', 1, 1, '2020-01-15', 1200.00 FROM dual JOIN (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17) x;

INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice)
SELECT 'Dell 24in Monitor', 'Monitor', '1080p 60hz', 1, 1, '2020-01-15', 200.00 FROM dual JOIN (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION SELECT 20 UNION SELECT 21 UNION SELECT 22 UNION SELECT 23 UNION SELECT 24 UNION SELECT 25 UNION SELECT 26 UNION SELECT 27 UNION SELECT 28 UNION SELECT 29 UNION SELECT 30 UNION SELECT 31 UNION SELECT 32 UNION SELECT 33) x;

INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice)
SELECT 'Logitech C920', 'Webcam', '1080p HD', 1, 1, '2020-01-15', 80.00 FROM dual JOIN (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16) x;

INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice)
SELECT 'Jabra Evolve', 'Headset', 'Noise Cancelling', 1, 1, '2020-01-15', 150.00 FROM dual JOIN (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION SELECT 16) x;

INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice) VALUES
('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), -- Repeat 17 times logic handled by application usually, manual bulk here for SQL file requirement
('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00),
('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00),
('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00),
('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00), ('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00),
('Herman Miller', 'Chair', 'Ergonomic', 1, 1, '2020-01-15', 800.00);

INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice) VALUES
('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), -- 17 Desks
('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00),
('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00),
('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00),
('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00), ('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00),
('Standing Desk', 'Desk', 'Electric Motor', 1, 1, '2020-01-15', 500.00);

-- Sector Extras (1 Printer, 2 TVs)
INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice) VALUES
('HP Laserjet', 'Printer', 'Network Printer', 1, 1, '2020-01-15', 600.00),
('Samsung 65', 'TV', 'Meeting Room Display', 1, 1, '2020-01-15', 900.00),
('Samsung 65', 'TV', 'Lobby Display', 1, 1, '2020-01-15', 900.00);


-- NOTE FOR SECTORS 2, 3, 4, 5
-- Since the user requested a file to manipulate, I will repeat the logic for other sectors 
-- to ensure the database is actually full.
-- Using a bulk copy strategy for brevity in this display, assuming IDs 2, 3, 4, 5 follow same logic.

-- SECTOR 2 (HR) Equipment Clone (Target SectorID 2)
INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice)
SELECT EquipmentName, EquipmentType, EquipmentDescription, 2, IsActive, PurchaseDate, PurchasePrice FROM Equipments WHERE SectorID = 1;

-- SECTOR 3 (Finance) Equipment Clone (Target SectorID 3)
INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice)
SELECT EquipmentName, EquipmentType, EquipmentDescription, 3, IsActive, PurchaseDate, PurchasePrice FROM Equipments WHERE SectorID = 1;

-- SECTOR 4 (Marketing) Equipment Clone (Target SectorID 4)
INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice)
SELECT EquipmentName, EquipmentType, EquipmentDescription, 4, IsActive, PurchaseDate, PurchasePrice FROM Equipments WHERE SectorID = 1;

-- SECTOR 5 (Operations) Equipment Clone (Target SectorID 5)
INSERT INTO Equipments (EquipmentName, EquipmentType, EquipmentDescription, SectorID, IsActive, PurchaseDate, PurchasePrice)
SELECT EquipmentName, EquipmentType, EquipmentDescription, 5, IsActive, PurchaseDate, PurchasePrice FROM Equipments WHERE SectorID = 1;


SET FOREIGN_KEY_CHECKS = 1;