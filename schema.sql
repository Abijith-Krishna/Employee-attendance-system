-- ============================================
-- Employee Attendance System - Database Schema
-- ============================================

DROP DATABASE IF EXISTS attendance_db;
CREATE DATABASE attendance_db;
USE attendance_db;

-- ---------------------------
-- Departments Table
-- ---------------------------
CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL UNIQUE
);

-- ---------------------------
-- Employees Table
-- ---------------------------
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dept_id INT,
    designation VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    date_joined DATE,
    status ENUM('Active','Inactive') DEFAULT 'Active',
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
        ON DELETE SET NULL
);

-- ---------------------------
-- Attendance Table
-- ---------------------------
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT NOT NULL,
    date DATE NOT NULL,
    check_in TIME,
    check_out TIME,
    status ENUM('Present','Absent','Late','Half-Day','Leave') DEFAULT 'Present',
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
        ON DELETE CASCADE,
    UNIQUE (emp_id, date)
);

-- ---------------------------
-- Leaves Table
-- ---------------------------
CREATE TABLE leaves (
    leave_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT NOT NULL,
    leave_type VARCHAR(30),
    start_date DATE,
    end_date DATE,
    reason VARCHAR(200),
    status ENUM('Pending','Approved','Rejected') DEFAULT 'Pending',
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
        ON DELETE CASCADE
);

-- ---------------------------
-- Indexes for performance
-- ---------------------------
CREATE INDEX idx_attendance_date ON attendance(date);
CREATE INDEX idx_attendance_emp ON attendance(emp_id);
CREATE INDEX idx_leaves_emp ON leaves(emp_id);
