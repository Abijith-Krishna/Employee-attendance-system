# Schema Design

## Entities and Relationships

- **departments** (1) → (many) **employees**
  Each employee belongs to one department; a department has many employees.

- **employees** (1) → (many) **attendance**
  Each employee has many attendance records (one per day, enforced by a UNIQUE constraint on `emp_id + date`).

- **employees** (1) → (many) **leaves**
  Each employee can request many leave records.

## Table Notes

**departments**
- `dept_id` — primary key
- `dept_name` — unique department name

**employees**
- `emp_id` — primary key
- `dept_id` — foreign key to `departments`
- `status` — Active/Inactive, used to exclude ex-employees from daily reports

**attendance**
- `attendance_id` — primary key
- `emp_id` — foreign key to `employees`
- `UNIQUE(emp_id, date)` — guarantees only one attendance row per employee per day
- `status` — Present / Absent / Late / Half-Day / Leave

**leaves**
- `leave_id` — primary key
- `emp_id` — foreign key to `employees`
- `status` — Pending / Approved / Rejected (approval workflow)

## ER Diagram

Build the diagram quickly at [dbdiagram.io](https://dbdiagram.io) using this DBML:

```
Table departments {
  dept_id int [pk, increment]
  dept_name varchar
}

Table employees {
  emp_id int [pk, increment]
  first_name varchar
  last_name varchar
  dept_id int [ref: > departments.dept_id]
  designation varchar
  email varchar
  phone varchar
  date_joined date
  status varchar
}

Table attendance {
  attendance_id int [pk, increment]
  emp_id int [ref: > employees.emp_id]
  date date
  check_in time
  check_out time
  status varchar
}

Table leaves {
  leave_id int [pk, increment]
  emp_id int [ref: > employees.emp_id]
  leave_type varchar
  start_date date
  end_date date
  reason varchar
  status varchar
}
```

Paste this into dbdiagram.io, export as PNG, and save it as `docs/ER-diagram.png`.
