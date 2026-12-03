-- Create the Database
CREATE DATABASE IF NOT EXISTS CompanyDB;
USE CompanyDB;

-- Table 3: Sectors
-- (Created first because Divisions depend on it)
CREATE TABLE IF NOT EXISTS Sectors 
(
    SectorID            INT AUTO_INCREMENT PRIMARY KEY,
    SectorName          VARCHAR(100) NOT NULL,
    SectorDescription   TEXT,
    IsActive            TINYINT(1) NOT NULL DEFAULT 1,
    CreationDate        DATE NOT NULL,
    Note                TEXT
);

-- Table 4: Divisions
-- (Created second because Employees and Equipment depend on it)
CREATE TABLE IF NOT EXISTS Divisions 
(
    DivisionID          INT AUTO_INCREMENT PRIMARY KEY,
    DivisionName        VARCHAR(100) NOT NULL,
    SectorID            INT NOT NULL,
    IsActive            TINYINT(1) NOT NULL DEFAULT 1,
    CreationDate        DATE NOT NULL,
    Note                TEXT,
    
    FOREIGN KEY (SectorID) REFERENCES Sectors(SectorID)
);

-- Table 2: Career
-- (Created before Employees)
CREATE TABLE IF NOT EXISTS Career 
(
    JobID           INT AUTO_INCREMENT PRIMARY KEY,
    JobName         VARCHAR(100) NOT NULL,
    JobDescription  TEXT,
    Note            TEXT
);

-- Table 1: Employees
CREATE TABLE IF NOT EXISTS Employees 
(
    NumberID        INT AUTO_INCREMENT PRIMARY KEY,
    FullName        VARCHAR(150) NOT NULL,
    DivisionID      INT NOT NULL,
    JobID           INT NOT NULL,
    IsIntern        TINYINT(1) NOT NULL DEFAULT 0, -- 1 if Intern, 0 if not
    IsActive        TINYINT(1) NOT NULL DEFAULT 1,
    EmploymentDate  DATE NOT NULL,
    FiredDate       DATE DEFAULT NULL,
    Note            TEXT,

    FOREIGN KEY (DivisionID) REFERENCES Divisions(DivisionID),
    FOREIGN KEY (JobID) REFERENCES Career(JobID)
);

-- Table 5: Equipments
CREATE TABLE IF NOT EXISTS Equipments (
    EquipmentID             INT AUTO_INCREMENT PRIMARY KEY,
    EquipmentName           VARCHAR(100) NOT NULL,
    EquipmentType           VARCHAR(50) NOT NULL, -- e.g., 'Computer', 'Monitor', 'Printer'
    EquipmentDescription    TEXT DEFAULT NULL,   -- Specs
    SectorID              INT NOT NULL,
    IsActive                TINYINT(1) NOT NULL DEFAULT 1,
    PurchaseDate            DATE,
    PurchasePrice           DECIMAL(10, 2),
    Note                    TEXT,

    FOREIGN KEY (SectorID) REFERENCES Sectors(SectorID)
);