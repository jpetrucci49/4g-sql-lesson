# EduTrack Data Audit #2 — Related Tables

## Entity-Relationship Diagram:

[Open File](diagram.png)

## Queries — INNER JOIN:

### List every enrollment showing the student's full name, the course title, and their completion percentage:

| student_name    | course_title           | completion_percentage |
| --------------- | ---------------------- | --------------------- |
| Emily Watson    | Intro to Python        | 85                    |
| Emily Watson    | Web Design Basics      | 60                    |
| Klaus Weber     | Intro to Python        | 92                    |
| Klaus Weber     | Data Analysis with SQL | 78                    |
| Lucia Fernandes | Web Design Basics      | 5                     |
| Lucia Fernandes | Digital Marketing 101  | 3                     |
| Marco Rossi     | Advanced Python        | 95                    |
| Marco Rossi     | Intro to Python        | 88                    |
| Yuki Nakamura   | Data Analysis with SQL | 45                    |
| Yuki Nakamura   | UI/UX Fundamentals     | 0                     |
| Pierre Dubois   | UI/UX Fundamentals     | 0                     |
| Priya Sharma    | Digital Marketing 101  | 70                    |
| Priya Sharma    | Intro to Python        | 55                    |
| Pierre Dubois   | Data Analysis with SQL | 20                    |
| Emily Watson    | Advanced Python        | 40                    |
| Lucia Fernandes | Advanced Python        | 0                     |

### Show the name and email of students who have passed at least one course, along with the title of the course they passed:

| student_name | student_email                     | course_title           |
| ------------ | --------------------------------- | ---------------------- |
| Emily Watson | emily.watson@student.edutrack.com | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Intro to Python        |
| Klaus Weber  | klaus.weber@student.edutrack.com  | Data Analysis with SQL |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Advanced Python        |
| Marco Rossi  | marco.rossi@student.edutrack.com  | Intro to Python        |
| Priya Sharma | priya.sharma@student.edutrack.com | Digital Marketing 101  |

### Calculate the average completion percentage per instructor, ordered from highest to lowest:

| instructor_name    | average_completion     |
| ------------------ | ---------------------- |
| Marta López        | 66.1428571428571429    |
| Carlos Vega        | 40.0000000000000000    |
| Lucia Prades       | 36.5000000000000000    |
| Pending assignment | 0.00000000000000000000 |


## Queries — LEFT JOIN (detecting missing data):

### Find all students who have **no enrollments** — they registered on the platform but never signed up for a course:

| student_name  | student_email                      |
| ------------- | ---------------------------------- |
| Giulia Romano | giulia.romano@student.edutrack.com |

### Find all courses that have **no enrollments** — they exist in the catalog but no one has signed up:

| course_title    |
| --------------- |
| Email Campaigns |

## Queries — Aggregation across tables:

### Count how many courses each student is enrolled in; show only students enrolled in **more than one course**:

| student_name    | course_count |
| --------------- | ------------ |
| Pierre Dubois   | 2            |
| Marco Rossi     | 2            |
| Priya Sharma    | 2            |
| Yuki Nakamura   | 2            |
| Lucia Fernandes | 3            |
| Emily Watson    | 3            |
| Klaus Weber     | 2            |

### Calculate total revenue per category using the course price from the `courses` table (`monthly_fee`), not the historical payment in `enrollments`:

| category    | total_revenue |
| ----------- | ------------- |
| Marketing   | 59.98         |
| Programming | 409.93        |
| Design      | 169.96        |
| Data        | 179.97        |

### Show each instructor alongside the number of students currently enrolled in their courses:

| instructor_name    | student_count |
| ------------------ | ------------- |
| Carlos Vega        | 5             |
| Pending assignment | 2             |
| Lucia Prades       | 2             |
| Marta López        | 7             |

## Queries — Data integrity:

### Check for enrollments where the `student_id` does not match any existing student (orphaned records):

Success. No rows returned

### Check for enrollments where the `course_id` does not match any existing course (orphaned records):

Success. No rows returned


<!-- EduTrack Data Audit_v1 below this line, ^^^v2 above^^^ -->


# EduTrack Data Audit #1

## Queries — Reading and Filtering

### List all enrollments for the course `'Intro to Python'`, showing student name, email, and completion percentage:

| student_name | student_email                     | completion_percentage |
| ------------ | --------------------------------- | --------------------- |
| Emily Watson | emily.watson@student.edutrack.com | 85                    |
| Klaus Weber  | klaus.weber@student.edutrack.com  | 92                    |
| Marco Rossi  | marco.rossi@student.edutrack.com  | 88                    |
| James Miller | james.miller@test.com             | 30                    |
| Priya Sharma | priya.sharma@student.edutrack.com | 55                    |


### Retrieve all enrollments where `completion_percentage` is less than 10 — these are potential dropouts:

| id | student_id | student_name    | student_email                        | course_id | course_title          | category  | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor   |
| -- | ---------- | --------------- | ------------------------------------ | --------- | --------------------- | --------- | --------------- | --------------------- | ------ | ---------------- | ------------ |
| 5  | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 2         | Web Design Basics     | Design    | 2024-06-20      | 5                     | false  | 39.99            | Carlos Vega  |
| 6  | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 4         | Digital Marketing 101 | Marketing | 2024-07-01      | 3                     | false  | 29.99            | Lucia Prades |
| 10 | 5          | Yuki Nakamura   | yuki.nakamura@student.edutrack.com   | 6         | UI/UX Fundamentals    | Design    | 2024-10-11      | 0                     | false  | 44.99            | null         |
| 11 | 6          | Pierre Dubois   | pierre.dubois@student.edutrack.com   | 6         | UI/UX Fundamentals    | Design    | 2024-11-05      | 0                     | false  | 44.99            | null         |

### Find all enrollments where the instructor field is `NULL`:

| id | student_id | student_name  | student_email                      | course_id | course_title       | category | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor |
| -- | ---------- | ------------- | ---------------------------------- | --------- | ------------------ | -------- | --------------- | --------------------- | ------ | ---------------- | ---------- |
| 10 | 5          | Yuki Nakamura | yuki.nakamura@student.edutrack.com | 6         | UI/UX Fundamentals | Design   | 2024-10-11      | 0                     | false  | 44.99            | null       |
| 11 | 6          | Pierre Dubois | pierre.dubois@student.edutrack.com | 6         | UI/UX Fundamentals | Design   | 2024-11-05      | 0                     | false  | 44.99            | null       |

### List the 5 students with the highest `completion_percentage` who have **not** yet passed (`passed = false`):

| student_name  | completion_percentage |
| ------------- | --------------------- |
| Emily Watson  | 60                    |
| Priya Sharma  | 55                    |
| Yuki Nakamura | 45                    |
| Emily Watson  | 40                    |
| James Miller  | 30                    |

### Show all enrollments created in the last year, ordered by `enrollment_date` descending:

| id | student_id | student_name    | student_email                        | course_id | course_title           | category    | enrollment_date | completion_percentage | passed | monthly_fee_paid | instructor  |
| -- | ---------- | --------------- | ------------------------------------ | --------- | ---------------------- | ----------- | --------------- | --------------------- | ------ | ---------------- | ----------- |
| 18 | 3          | Lucia Fernandes | lucia.fernandes@student.edutrack.com | 5         | Advanced Python        | Programming | 2025-04-01      | 0                     | false  | 69.99            | Carlos Vega |
| 17 | 1          | Emily Watson    | emily.watson@student.edutrack.com    | 5         | Advanced Python        | Programming | 2025-03-05      | 40                    | false  | 69.99            | Carlos Vega |
| 16 | 6          | Pierre Dubois   | pierre.dubois@student.edutrack.com   | 3         | Data Analysis with SQL | Data        | 2025-02-20      | 20                    | false  | 59.99            | Marta López |
| 15 | 7          | Priya Sharma    | priya.sharma@student.edutrack.com    | 1         | Intro to Python        | Programming | 2025-01-10      | 55                    | false  | 49.99            | Marta López |40                    | false  | 69.99            | Carlos Vega |


## Queries — Data Corrections

### **INSERT** the missing enrollment record provided in the brief (student name, email, course, date, and initial values are specified in the `edutrack.sql` comments):

Success. No rows returned

### **UPDATE** all enrollments where `instructor` is `NULL` — assign the default value `'Pending assignment'`:

Success. No rows returned

### **DELETE** all enrollments tied to the imported test accounts (`@test.com`) — confirm the affected rows with a SELECT first:

Success. No rows returned


## Queries — Aggregation and Reporting

### Count the number of enrollments grouped by `category`:

| category    | count |
| ----------- | ----- |
| Marketing   | 2     |
| Programming | 7     |
| Design      | 4     |
| Data        | 3     |

### Calculate the average `completion_percentage` grouped by `course_title`, ordered from lowest to highest:

| course_title           | avg                    |
| ---------------------- | ---------------------- |
| UI/UX Fundamentals     | 0.00000000000000000000 |
| Web Design Basics      | 32.5000000000000000    |
| Digital Marketing 101  | 36.5000000000000000    |
| Advanced Python        | 45.0000000000000000    |
| Data Analysis with SQL | 47.6666666666666667    |
| Intro to Python        | 80.0000000000000000    |

### Show only the courses with **more than 3 enrollments** (use `HAVING`):

| course_title    | count |
| --------------- | ----- |
| Intro to Python | 4     |

### Calculate total revenue (`SUM` of `monthly_fee_paid`) grouped by `category`, ordered from highest to lowest:

| category    | sum    |
| ----------- | ------ |
| Programming | 409.93 |
| Data        | 179.97 |
| Design      | 169.96 |
| Marketing   | 59.98  |