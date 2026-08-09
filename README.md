# Employee Attendance System (SQL)

A relational database project for tracking employee attendance, leaves, and department-wise reports — built entirely in SQL (MySQL).

## Problem Statement

Organizations need a reliable way to track daily employee attendance, manage leave requests, and generate reports (monthly attendance %, late arrivals, department summaries) without manual spreadsheets. This project models that system as a normalized relational database.

## Features

- Employee and department management
- Daily attendance tracking (check-in / check-out / status)
- Leave request tracking with approval workflow
- Auto-detection of late arrivals via stored procedure
- Auto-marking of absentees for employees with no attendance record
- Report queries: daily attendance, monthly attendance %, department summaries, late-arrival rankings, and more

## Tech Stack

- **Database:** MySQL 8.x (also compatible with MariaDB with minor tweaks)
- **Tools used:** MySQL Workbench / any MySQL client

## Project Structure

```
employee-attendance-system/
├── README.md
├── sql/
│   ├── schema.sql          # Table creation
│   ├── sample_data.sql     # Sample records for testing
│   ├── queries.sql         # Report / analysis queries
│   ├── procedures.sql      # Stored procedures & triggers
│   └── drop_tables.sql     # Cleanup script
└── docs/
    └── schema-design.md    # ER diagram + design notes
```

## Entity Relationship Overview

- `departments` 1 → many `employees`
- `employees` 1 → many `attendance`
- `employees` 1 → many `leaves`

See [docs/schema-design.md](docs/schema-design.md) for full details and a ready-to-paste ER diagram definition.

## Setup Instructions

1. Clone this repo:
   ```bash
   git clone https://github.com/<your-username>/employee-attendance-system.git
   cd employee-attendance-system
   ```

2. Open MySQL and run the schema:
   ```bash
   mysql -u root -p < sql/schema.sql
   ```

3. Load sample data:
   ```bash
   mysql -u root -p attendance_db < sql/sample_data.sql
   ```

4. (Optional) Load stored procedures and triggers:
   ```bash
   mysql -u root -p attendance_db < sql/procedures.sql
   ```

5. Run report queries:
   ```bash
   mysql -u root -p attendance_db < sql/queries.sql
   ```

   Or open `sql/queries.sql` in MySQL Workbench and run queries individually to see results.

## Sample Query & Output

```sql
SELECT e.emp_id, CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
       ROUND(SUM(a.status = 'Present') / COUNT(a.attendance_id) * 100, 2) AS attendance_pct
FROM attendance a
JOIN employees e ON a.emp_id = e.emp_id
GROUP BY e.emp_id;
```

| emp_id | employee_name | attendance_pct |
|--------|----------------|-----------------|
| 1      | Aarav Sharma   | 60.00           |
| 2      | Priya Verma    | 100.00          |
| 3      | Rohan Gupta    | 40.00           |

*(Add your own screenshots here after running the queries locally.)*

## Stored Procedures

| Procedure | Purpose |
|---|---|
| `mark_check_in(emp_id)` | Records check-in time for today, marks Late if after 9:15 AM |
| `mark_check_out(emp_id)` | Records check-out time for today |
| `get_monthly_report(emp_id, month, year)` | Returns full attendance history for a given month |
| `mark_absentees(date)` | Marks Active employees with no record on a date as Absent |

A trigger (`trg_validate_checkout`) prevents check-out times earlier than check-in times.

## Future Improvements

- Add a simple CLI or web frontend (Python/Flask) for data entry
- Automate `mark_absentees` via a MySQL scheduled event
- Add role-based access (Admin vs Employee views)
- Export monthly reports to PDF/Excel

## Author

Built as a DBMS/academic project. Feel free to fork and extend.
