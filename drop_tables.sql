-- ============================================
-- Employee Attendance System - Cleanup Script
-- ============================================
USE attendance_db;

DROP TRIGGER IF EXISTS trg_validate_checkout;
DROP PROCEDURE IF EXISTS mark_check_in;
DROP PROCEDURE IF EXISTS mark_check_out;
DROP PROCEDURE IF EXISTS get_monthly_report;
DROP PROCEDURE IF EXISTS mark_absentees;

DROP TABLE IF EXISTS leaves;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
