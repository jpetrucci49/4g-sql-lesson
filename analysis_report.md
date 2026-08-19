# EduTrack Data Audit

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