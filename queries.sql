-- ============================================
-- Employee Attendance System - Report Queries
-- ============================================
USE attendance_db;

-- 1. View all employees with department names
SELECT e.emp_id, e.first_name, e.last_name, d.dept_name, e.designation, e.status
FROM employees e
LEFT JOIN departments d ON e.dept_id = d.dept_id;

-- 2. Today's attendance report
SELECT e.first_name, e.last_name, a.check_in, a.check_out, a.status
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
WHERE a.date = CURDATE();

-- 3. Attendance report for a specific date
SELECT e.first_name, e.last_name, a.check_in, a.check_out, a.status
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
WHERE a.date = '2026-08-05';

-- 4. Monthly attendance percentage per employee
SELECT e.emp_id, CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
       COUNT(a.attendance_id) AS total_days_marked,
       SUM(a.status = 'Present') AS days_present,
       ROUND(SUM(a.status = 'Present') / COUNT(a.attendance_id) * 100, 2) AS attendance_pct
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
WHERE MONTH(a.date) = 8 AND YEAR(a.date) = 2026
GROUP BY e.emp_id, employee_name
ORDER BY attendance_pct DESC;

-- 5. List of employees who were absent on a given date
SELECT e.first_name, e.last_name, d.dept_name
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
JOIN departments d ON e.dept_id = d.dept_id
WHERE a.date = '2026-08-06' AND a.status = 'Absent';

-- 6. Employees with the most late arrivals this month
SELECT e.first_name, e.last_name, COUNT(*) AS late_count
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
WHERE a.status = 'Late' AND MONTH(a.date) = 8 AND YEAR(a.date) = 2026
GROUP BY e.emp_id
ORDER BY late_count DESC;

-- 7. Department-wise attendance summary
SELECT d.dept_name,
       SUM(a.status = 'Present') AS present_count,
       SUM(a.status = 'Absent') AS absent_count,
       SUM(a.status = 'Late') AS late_count,
       SUM(a.status = 'Leave') AS leave_count
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- 8. Employees who worked less than 8 hours on a given day
SELECT e.first_name, e.last_name, a.date, a.check_in, a.check_out,
       TIMESTAMPDIFF(HOUR, a.check_in, a.check_out) AS hours_worked
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
WHERE a.check_in IS NOT NULL AND a.check_out IS NOT NULL
  AND TIMESTAMPDIFF(HOUR, a.check_in, a.check_out) < 8;

-- 9. Pending leave requests
SELECT e.first_name, e.last_name, l.leave_type, l.start_date, l.end_date, l.reason
FROM leaves l
JOIN employees e ON l.emp_id = e.emp_id
WHERE l.status = 'Pending';

-- 10. Employee attendance history (single employee)
SELECT date, check_in, check_out, status
FROM attendance
WHERE emp_id = 1
ORDER BY date DESC;

-- 11. Employees who have never been absent
SELECT e.first_name, e.last_name
FROM employees e
WHERE e.emp_id NOT IN (
    SELECT DISTINCT emp_id FROM attendance WHERE status = 'Absent'
);

-- 12. Full attendance sheet (matrix-style: employee vs date)
SELECT e.first_name, e.last_name, a.date, a.status
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
ORDER BY a.date, e.first_name;
