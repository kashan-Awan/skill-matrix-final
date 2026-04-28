-- Dawlance Skills Matrix SQL Schema
-- Generated from MongoDB models


CREATE TABLE Department (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(255) NOT NULL UNIQUE,
    description NVARCHAR(MAX) DEFAULT '',
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);


CREATE TABLE Manager (
    id INT IDENTITY(1,1) PRIMARY KEY,
    password NVARCHAR(255),
    name NVARCHAR(255) NOT NULL,
    email NVARCHAR(255) NOT NULL UNIQUE,
    department_id INT NOT NULL FOREIGN KEY REFERENCES Department(id),
    phone NVARCHAR(50) DEFAULT '',
    employee_id NVARCHAR(255) NOT NULL UNIQUE,
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);


CREATE TABLE Admin (
    id INT IDENTITY(1,1) PRIMARY KEY,
    password NVARCHAR(255),
    name NVARCHAR(255) NOT NULL,
    email NVARCHAR(255) NOT NULL UNIQUE,
    employee_id NVARCHAR(255) NOT NULL UNIQUE,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);


CREATE TABLE Employee (
    id INT IDENTITY(1,1) PRIMARY KEY,
    password NVARCHAR(255),
    name NVARCHAR(255) NOT NULL,
    employee_id NVARCHAR(255) NOT NULL UNIQUE,
    department_id INT NOT NULL FOREIGN KEY REFERENCES Department(id),
    gender NVARCHAR(10) NOT NULL,
    title NVARCHAR(255) NOT NULL,
    email NVARCHAR(255),
    phone NVARCHAR(50) DEFAULT '',
    date_of_birth DATE,
    hire_date DATE DEFAULT GETDATE(),
    years_experience INT DEFAULT 0,
    role NVARCHAR(20) NOT NULL DEFAULT 'user',
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);
-- Add gender and role constraints after table creation
ALTER TABLE Employee ADD CONSTRAINT chk_gender CHECK (gender IN ('Male', 'Female'));
ALTER TABLE Employee ADD CONSTRAINT chk_role CHECK (role IN ('user', 'manager', 'admin'));


CREATE TABLE Skill (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(255) NOT NULL UNIQUE,
    description NVARCHAR(MAX) DEFAULT '',
    category NVARCHAR(20) NOT NULL,
    is_machine_related BIT DEFAULT 0,
    is_critical BIT DEFAULT 0,
    female_eligible BIT DEFAULT 1,
    department_id INT FOREIGN KEY REFERENCES Department(id),
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);
ALTER TABLE Skill ADD CONSTRAINT chk_category CHECK (category IN ('MACHINE', 'LABOUR', 'TECHNICAL', 'SAFETY'));


CREATE TABLE Machine (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(255) NOT NULL,
    machine_id NVARCHAR(255) NOT NULL UNIQUE,
    department_id INT NOT NULL FOREIGN KEY REFERENCES Department(id),
    type NVARCHAR(255) NOT NULL,
    manufacturer NVARCHAR(255) DEFAULT '',
    model NVARCHAR(255) DEFAULT '',
    status NVARCHAR(20) DEFAULT 'ACTIVE',
    install_date DATE,
    last_maintenance_date DATE,
    specifications NVARCHAR(MAX) DEFAULT '{}',
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);
ALTER TABLE Machine ADD CONSTRAINT chk_status CHECK (status IN ('ACTIVE', 'MAINTENANCE', 'INACTIVE'));


CREATE TABLE EmployeeSkill (
    id INT IDENTITY(1,1) PRIMARY KEY,
    employee_id INT NOT NULL FOREIGN KEY REFERENCES Employee(id),
    skill_id INT NOT NULL FOREIGN KEY REFERENCES Skill(id),
    level NVARCHAR(10) NOT NULL,
    acquired_date DATE DEFAULT GETDATE(),
    last_assessed_date DATE DEFAULT GETDATE(),
    certification_date DATE,
    notes NVARCHAR(MAX) DEFAULT '',
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE(),
    CONSTRAINT uq_employee_skill UNIQUE (employee_id, skill_id, is_deleted)
);
ALTER TABLE EmployeeSkill ADD CONSTRAINT chk_level CHECK (level IN ('None', 'Low', 'Medium', 'High', 'Expert'));


CREATE TABLE EmployeeWorkHistory (
    id INT IDENTITY(1,1) PRIMARY KEY,
    employee_id INT NOT NULL FOREIGN KEY REFERENCES Employee(id),
    department_id INT NOT NULL FOREIGN KEY REFERENCES Department(id),
    machine_id INT FOREIGN KEY REFERENCES Machine(id),
    skill_id INT NOT NULL FOREIGN KEY REFERENCES Skill(id),
    work_date DATE NOT NULL,
    hours_worked INT DEFAULT 8,
    productivity FLOAT DEFAULT 0,
    quality_score FLOAT DEFAULT 0,
    notes NVARCHAR(MAX) DEFAULT '',
    shift NVARCHAR(10) DEFAULT 'DAY',
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);
ALTER TABLE EmployeeWorkHistory ADD CONSTRAINT chk_shift CHECK (shift IN ('DAY', 'NIGHT', 'EVENING'));


CREATE TABLE SkillMatrix (
    id INT IDENTITY(1,1) PRIMARY KEY,
    department_id INT NOT NULL FOREIGN KEY REFERENCES Department(id),
    name NVARCHAR(255) NOT NULL,
    employee_id INT NOT NULL FOREIGN KEY REFERENCES Employee(id),
    description NVARCHAR(MAX) DEFAULT '',
    matrix_data NVARCHAR(MAX) NOT NULL,
    version NVARCHAR(20) DEFAULT '1.0',
    is_active BIT DEFAULT 1,
    created_by INT FOREIGN KEY REFERENCES Employee(id),
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);


CREATE TABLE ExportLog (
    id INT IDENTITY(1,1) PRIMARY KEY,
    manager_id INT NOT NULL FOREIGN KEY REFERENCES Employee(id),
    department_id INT NOT NULL FOREIGN KEY REFERENCES Department(id),
    export_type NVARCHAR(30) NOT NULL,
    file_name NVARCHAR(255) NOT NULL,
    file_path NVARCHAR(255) DEFAULT '',
    status NVARCHAR(20) DEFAULT 'PENDING',
    record_count INT DEFAULT 0,
    error_message NVARCHAR(MAX) DEFAULT '',
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);
ALTER TABLE ExportLog ADD CONSTRAINT chk_export_type CHECK (export_type IN ('SKILL_MATRIX', 'EMPLOYEE_REPORT', 'PERFORMANCE_REPORT', 'WORK_HISTORY'));
ALTER TABLE ExportLog ADD CONSTRAINT chk_status CHECK (status IN ('PENDING', 'COMPLETED', 'FAILED'));


CREATE TABLE DepartmentPerformance (
    id INT IDENTITY(1,1) PRIMARY KEY,
    department_id INT NOT NULL FOREIGN KEY REFERENCES Department(id),
    department_name NVARCHAR(255) NOT NULL,
    month INT NOT NULL,
    year INT NOT NULL,
    score FLOAT NOT NULL,
    employee_count INT NOT NULL,
    machine_count INT NOT NULL,
    calculated_at DATETIME DEFAULT GETDATE(),
    is_deleted BIT DEFAULT 0,
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);
ALTER TABLE DepartmentPerformance ADD CONSTRAINT chk_month CHECK (month BETWEEN 1 AND 12);


CREATE TABLE UserAccount (
    id INT IDENTITY(1,1) PRIMARY KEY,
    email NVARCHAR(255) NOT NULL UNIQUE,
    password NVARCHAR(255),
    role NVARCHAR(20) DEFAULT 'user',
    employee_id INT FOREIGN KEY REFERENCES Employee(id)
);
ALTER TABLE UserAccount ADD CONSTRAINT chk_user_role CHECK (role IN ('admin', 'manager', 'user'));


-- NVARCHAR(MAX) is used for flexible fields (matrix_data, specifications).
-- BIT is used for boolean values.
-- IDENTITY(1,1) is used for auto-incrementing primary keys.
-- Constraints for enums are added after table creation.
-- DATETIME and GETDATE() are used for timestamps.
