-- ============================================
-- Employee Attendance System - Procedures & Triggers
-- ============================================
USE attendance_db;

-- ---------------------------------------------------
-- Procedure: Mark check-in for an employee (today)
-- ---------------------------------------------------
DELIMITER //
CREATE PROCEDURE mark_check_in(IN p_emp_id INT)
BEGIN
    INSERT INTO attendance (emp_id, date, check_in, status)
    VALUES (p_emp_id, CURDATE(), CURTIME(), 'Present')
    ON DUPLICATE KEY UPDATE
        check_in = CURTIME(),
        status = IF(CURTIME() > '09:15:00', 'Late', 'Present');
END //
DELIMITER ;

-- ---------------------------------------------------
-- Procedure: Mark check-out for an employee (today)
-- ---------------------------------------------------
DELIMITER //
CREATE PROCEDURE mark_check_out(IN p_emp_id INT)
BEGIN
    UPDATE attendance
    SET check_out = CURTIME()
    WHERE emp_id = p_emp_id AND date = CURDATE();
END //
DELIMITER ;

-- ---------------------------------------------------
-- Procedure: Get monthly attendance report for one employee
-- ---------------------------------------------------
DELIMITER //
CREATE PROCEDURE get_monthly_report(IN p_emp_id INT, IN p_month INT, IN p_year INT)
BEGIN
    SELECT date, check_in, check_out, status
    FROM attendance
    WHERE emp_id = p_emp_id
      AND MONTH(date) = p_month
      AND YEAR(date) = p_year
    ORDER BY date;
END //
DELIMITER ;

-- ---------------------------------------------------
-- Procedure: Auto-mark Absent for employees with no
-- attendance record for a given date (run via a daily
-- scheduled event, or call manually at day-end)
-- ---------------------------------------------------
DELIMITER //
CREATE PROCEDURE mark_absentees(IN p_date DATE)
BEGIN
    INSERT INTO attendance (emp_id, date, status)
    SELECT e.emp_id, p_date, 'Absent'
    FROM employees e
    WHERE e.status = 'Active'
      AND e.emp_id NOT IN (
          SELECT emp_id FROM attendance WHERE date = p_date
      );
END //
DELIMITER ;

-- ---------------------------------------------------
-- Optional: Scheduled event to auto-run mark_absentees
-- daily at 11:59 PM (requires event_scheduler = ON)
-- ---------------------------------------------------
-- SET GLOBAL event_scheduler = ON;
--
-- DELIMITER //
-- CREATE EVENT daily_absentee_check
-- ON SCHEDULE EVERY 1 DAY
-- STARTS (TIMESTAMP(CURRENT_DATE) + INTERVAL 1 DAY + INTERVAL 23 HOUR + INTERVAL 59 MINUTE)
-- DO
-- BEGIN
--     CALL mark_absentees(CURDATE());
-- END //
-- DELIMITER ;

-- ---------------------------------------------------
-- Trigger: Prevent check-out before check-in
-- ---------------------------------------------------
DELIMITER //
CREATE TRIGGER trg_validate_checkout
BEFORE UPDATE ON attendance
FOR EACH ROW
BEGIN
    IF NEW.check_out IS NOT NULL AND NEW.check_in IS NOT NULL
       AND NEW.check_out < NEW.check_in THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Check-out time cannot be earlier than check-in time.';
    END IF;
END //
DELIMITER ;

-- ---------------------------------------------------
-- Example usage:
-- CALL mark_check_in(1);
-- CALL mark_check_out(1);
-- CALL get_monthly_report(1, 8, 2026);
-- CALL mark_absentees('2026-08-08');
-- ---------------------------------------------------
