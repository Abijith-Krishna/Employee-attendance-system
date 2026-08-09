-- ============================================
-- Employee Attendance System - Sample Data
-- ============================================
USE attendance_db;

-- ---------------------------
-- Departments
-- ---------------------------
INSERT INTO departments (dept_name) VALUES
('Human Resources'),
('Engineering'),
('Sales'),
('Finance');

-- ---------------------------
-- Employees
-- ---------------------------
INSERT INTO employees (first_name, last_name, dept_id, designation, email, phone, date_joined, status) VALUES
('Aarav', 'Sharma', 2, 'Software Engineer', 'aarav.sharma@company.com', '9876543210', '2023-01-15', 'Active'),
('Priya', 'Verma', 2, 'Senior Developer', 'priya.verma@company.com', '9876543211', '2022-06-10', 'Active'),
('Rohan', 'Gupta', 3, 'Sales Executive', 'rohan.gupta@company.com', '9876543212', '2023-03-20', 'Active'),
('Ananya', 'Iyer', 1, 'HR Manager', 'ananya.iyer@company.com', '9876543213', '2021-11-05', 'Active'),
('Karan', 'Mehta', 4, 'Accountant', 'karan.mehta@company.com', '9876543214', '2022-09-01', 'Active'),
('Sneha', 'Reddy', 2, 'QA Engineer', 'sneha.reddy@company.com', '9876543215', '2023-07-18', 'Active'),
('Vikram', 'Nair', 3, 'Sales Manager', 'vikram.nair@company.com', '9876543216', '2020-02-12', 'Inactive');

-- ---------------------------
-- Attendance (sample week: Aug 3 - Aug 7, 2026)
-- ---------------------------
INSERT INTO attendance (emp_id, date, check_in, check_out, status) VALUES
(1, '2026-08-03', '09:00:00', '18:00:00', 'Present'),
(1, '2026-08-04', '09:15:00', '18:00:00', 'Late'),
(1, '2026-08-05', '09:00:00', '18:00:00', 'Present'),
(1, '2026-08-06', NULL, NULL, 'Absent'),
(1, '2026-08-07', '09:00:00', '13:00:00', 'Half-Day'),

(2, '2026-08-03', '08:55:00', '18:05:00', 'Present'),
(2, '2026-08-04', '08:50:00', '18:00:00', 'Present'),
(2, '2026-08-05', '09:00:00', '18:00:00', 'Present'),
(2, '2026-08-06', '09:00:00', '18:00:00', 'Present'),
(2, '2026-08-07', '09:00:00', '18:00:00', 'Present'),

(3, '2026-08-03', '09:30:00', '18:00:00', 'Late'),
(3, '2026-08-04', NULL, NULL, 'Leave'),
(3, '2026-08-05', '09:00:00', '18:00:00', 'Present'),
(3, '2026-08-06', '09:00:00', '18:00:00', 'Present'),
(3, '2026-08-07', NULL, NULL, 'Absent'),

(4, '2026-08-03', '09:00:00', '18:00:00', 'Present'),
(4, '2026-08-04', '09:00:00', '18:00:00', 'Present'),
(4, '2026-08-05', '09:00:00', '18:00:00', 'Present'),
(4, '2026-08-06', '09:00:00', '18:00:00', 'Present'),
(4, '2026-08-07', '09:00:00', '18:00:00', 'Present'),

(5, '2026-08-03', NULL, NULL, 'Leave'),
(5, '2026-08-04', '09:10:00', '18:00:00', 'Late'),
(5, '2026-08-05', '09:00:00', '18:00:00', 'Present'),
(5, '2026-08-06', '09:00:00', '18:00:00', 'Present'),
(5, '2026-08-07', '09:00:00', '18:00:00', 'Present'),

(6, '2026-08-03', '09:00:00', '18:00:00', 'Present'),
(6, '2026-08-04', '09:00:00', '18:00:00', 'Present'),
(6, '2026-08-05', NULL, NULL, 'Absent'),
(6, '2026-08-06', '09:00:00', '18:00:00', 'Present'),
(6, '2026-08-07', '09:00:00', '18:00:00', 'Present');

-- ---------------------------
-- Leaves
-- ---------------------------
INSERT INTO leaves (emp_id, leave_type, start_date, end_date, reason, status) VALUES
(3, 'Sick Leave', '2026-08-04', '2026-08-04', 'Fever', 'Approved'),
(5, 'Casual Leave', '2026-08-03', '2026-08-03', 'Personal work', 'Approved'),
(1, 'Sick Leave', '2026-08-06', '2026-08-06', 'Not feeling well', 'Approved'),
(6, 'Casual Leave', '2026-08-10', '2026-08-11', 'Family function', 'Pending');
