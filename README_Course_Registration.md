# University Course Registration System

A relational database for managing departments, instructors, courses, students and enrollments at a university. The project includes the full schema (DDL), sample data (DML) and a suite of 10 SQL queries covering filtering, joins, aggregation, grouping and subqueries.

**Author:** Tanya Tazeen Khan

---

## Table of Contents

- [Overview](#overview)
- [Technologies](#technologies)
- [Database Design](#database-design)
- [Table Structure](#table-structure)
- [Sample Data](#sample-data)
- [Query Suite](#query-suite)
- [Getting Started](#getting-started)
- [Project Structure](#project-structure)
- [Author](#author)

## Overview

The system models the core workflow of course registration:

- A **department** offers courses and employs instructors.
- An **instructor** belongs to a department and teaches courses.
- A **student** registers for courses through **enrollments**, which record the enrollment date and the grade (empty until awarded).

The database enforces data integrity through primary keys, foreign keys, unique constraints, `NOT NULL` rules and a `CHECK` constraint on course credits.

## Technologies

- **MySQL** 8.0.16 or later (required for `CHECK` constraint enforcement)
- Standard SQL (DDL, DML, joins, aggregate functions, subqueries)

## Database Design

### Relationships

| Relationship | Type | Description |
|--------------|------|-------------|
| Department - Instructor | One-to-many | A department has many instructors |
| Department - Course | One-to-many | A department offers many courses |
| Instructor - Course | One-to-many | An instructor can teach many courses |
| Student - Course | Many-to-many | Resolved through the `Enrollment` table |

### Entity overview

```
Department ──< Instructor ──< Course >── Enrollment ──< Student
     └────────────────────────^
```

## Table Structure

### Department

| Column | Type | Constraints |
|--------|------|-------------|
| dept_id | VARCHAR(10) | Primary key |
| dept_name | VARCHAR(100) | Not null |
| building | VARCHAR(50) | |

### Instructor

| Column | Type | Constraints |
|--------|------|-------------|
| instructor_id | VARCHAR(10) | Primary key |
| name | VARCHAR(100) | Not null |
| email | VARCHAR(100) | Not null, unique |
| rank | VARCHAR(50) | e.g. Lecturer, Professor |
| dept_id | VARCHAR(10) | Foreign key to Department |

### Course

| Column | Type | Constraints |
|--------|------|-------------|
| course_id | VARCHAR(10) | Primary key |
| title | VARCHAR(150) | Not null |
| credits | INT | Not null, must be greater than 0 |
| level | VARCHAR(30) | Undergraduate or Graduate |
| dept_id | VARCHAR(10) | Foreign key to Department |
| instructor_id | VARCHAR(10) | Foreign key to Instructor |

### Student

| Column | Type | Constraints |
|--------|------|-------------|
| student_id | VARCHAR(10) | Primary key |
| name | VARCHAR(100) | Not null |
| email | VARCHAR(100) | Not null, unique |
| dob | DATE | |
| phone | VARCHAR(20) | |

### Enrollment

| Column | Type | Constraints |
|--------|------|-------------|
| enroll_id | VARCHAR(10) | Primary key |
| enroll_date | DATE | Not null |
| grade | VARCHAR(5) | Null until awarded |
| student_id | VARCHAR(10) | Foreign key to Student |
| course_id | VARCHAR(10) | Foreign key to Course |

## Sample Data

| Table | Records |
|-------|:-------:|
| Department | 10 |
| Instructor | 10 |
| Course | 12 |
| Student | 12 |
| Enrollment | 15 |

## Query Suite

| # | Concept | Business problem | Expected result |
|---|---------|------------------|-----------------|
| Q1 | Filtering (`WHERE`, `AND`) | Find standard 3-credit undergraduate courses for semester planning | 7 courses |
| Q2 | Filtering (`IS NULL`) | Identify enrollments with pending grades | 2 enrollments (E06, E11) |
| Q3 | Multi-table `INNER JOIN` | Basic transcript: student, course title and grade | 15 rows |
| Q4 | Three-table `INNER JOIN` | Course catalogue with department and instructor | 12 rows |
| Q5 | `LEFT JOIN` | Faculty list with home department | 10 rows |
| Q6 | `COUNT` + `GROUP BY` | Number of enrollments per course | 12 rows, sorted by popularity |
| Q7 | `AVG` + `GROUP BY` | Average credits per department | One row per department |
| Q8 | `SUM`, `MAX`, `MIN` | Overall credit-hour statistics | Total 37, max 4, min 2 |
| Q9 | `GROUP BY` + `HAVING` | Instructors teaching more than one course | Dr. Ahsan Raza, Dr. Sara Aziz |
| Q10 | Nested subquery | Roster of students in "Database Systems" | Hassan Ali, Bilal Khan |

### Example: course roster using a subquery

```sql
SELECT s.student_id, s.name, s.email
FROM Student s
WHERE s.student_id IN (
    SELECT e.student_id
    FROM Enrollment e
    WHERE e.course_id = (
        SELECT course_id FROM Course WHERE title = 'Database Systems'
    )
);
```

## Getting Started

### Prerequisites

- MySQL Server 8.0.16 or later
- A MySQL client such as MySQL Workbench, DBeaver or the `mysql` command line

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/<your-username>/university-course-registration.git
   cd university-course-registration
   ```

2. Run the script from the command line:

   ```bash
   mysql -u root -p < University_Course_Registration_System_SQL.sql
   ```

   Or open the file in MySQL Workbench and click **Execute**.

The script will:

1. Drop and recreate the `university_course_registration` database
2. Create all five tables
3. Insert the sample data
4. Define the 10 queries, ready to run individually

> **Note:** The script begins with `DROP DATABASE IF EXISTS`, so running it again resets the database and removes any changes you made.

## Project Structure

```
university-course-registration/
├── University_Course_Registration_System_SQL.sql   # Schema, sample data and queries
└── README.md                                        # Project documentation
```

## Author

**Tanya Tazeen Khan**
