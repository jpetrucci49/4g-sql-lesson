-- Queries — INNER JOIN:
--- enrollments showing full name, course title, & completion percentage:
select
    s.name as student_name,
    c.title as course_title,
    e.completion_percentage
from enrollments e
inner join students s on e.student_id = s.id
inner join courses c on e.course_id = c.id;

--- name & email of students who passed at least one course, & title of the course they passed:
select 
    s.name as student_name,
    s.email as student_email,
    c.title as course_title
from enrollments e
inner join students s on e.student_id = s.id
inner join courses c on e.course_id = c.id
WHERE e.passed = true;

--- average completion percentage per instructor, highest to lowest:
select
    c.instructor_name,
    avg(e.completion_percentage) as average_completion
from enrollments e
inner join courses c on e.course_id = c.id
group by c.instructor_name
order by average_completion desc;


-- Queries — LEFT JOIN:
--- students with no enrollments:
select
    s.name as student_name,
    s.email as student_email
from students s
left join enrollments e on s.id = e.student_id
where e.student_id is null;

--- courses with no enrollments:
select
    c.title as course_title
from courses c
left join enrollments e on c.id = e.course_id
where e.course_id is null;


-- Queries — Aggregation across tables:
--- students enrolled in more than one course & count of courses:
select
    s.name as student_name,
    count(e.course_id) as course_count
from students s
inner join enrollments e on s.id = e.student_id
group by s.name
having count(e.course_id) > 1;

--- revenue per category using monthly_fee from courses table:
select
    c.category,
    sum(c.monthly_fee) as total_revenue
from courses c
inner join enrollments e on c.id = e.course_id
group by c.category;

--- instructor & the number of students enrolled in their courses:
select
    c.instructor_name,
    count(e.student_id) as student_count
from courses c
inner join enrollments e on c.id = e.course_id
group by c.instructor_name;


-- Queries — Data integrity:
--- enrollments where the student_id does not match any student:
select
    e.id as enrollment_id,
    e.student_id,
    s.name as student_name
from enrollments e
left join students s on e.student_id = s.id
where s.id is null;

--- enrollments where the course_id does not match any course:
select
    e.id as enrollment_id,
    e.course_id,
    c.title as course_title
from enrollments e
left join courses c on e.course_id = c.id
where c.id is null;


-------- EduTrack Data Audit #1 below this line, audit #2 ^^^ above ^^^ --------


-- reading and filtering
--- student name, email, and completion percentage for enrollments of 'Intro to Python' course:
select
    student_name,
    student_email,
    completion_percentage
from
    enrollments
where
    course_title = 'Intro to Python';

--- enrollments where completion_percentage is less than 10:
select
    *
from
    enrollments
where
    completion_percentage < 10;

--- enrollments where the instructor is null:
select
    *
from
    enrollments
where
    instructor is null;

--- 5 students with the highest completion_percentage who have not passed:
select
    student_name,
    completion_percentage
from
    enrollments
where
    passed = false
order by
    completion_percentage desc
limit
    5;

--- enrollments created in the last year, ordered by enrollment_date, descending (completed in 2026, adjusted to 2025 for out of date coursework):
select
    *
from
    enrollments
where
    enrollment_date >= '2025-01-01'
order by
    enrollment_date desc;

-- select * from enrollments where enrollment_date between '2025-01-01' and '2025-12-31' order by enrollment_date desc;
-- data corrections:
--- insert missing enrollment record:
insert into
    enrollments (
        id,
        student_id,
        student_name,
        student_email,
        course_id,
        course_title,
        category,
        enrollment_date,
        completion_percentage,
        passed,
        monthly_fee_paid,
        instructor
    )
values
    (
        18,
        3,
        'Lucia Fernandes',
        'lucia.fernandes@student.edutrack.com',
        5,
        'Advanced Python',
        'Programming',
        '2025-04-01',
        0,
        false,
        69.99,
        'Carlos Vega'
    );

--- update instructor to 'Pending assignment' where instructor is null;
update enrollments
set
    instructor = 'Pending assignment'
where
    instructor is null;

--- delete test emails:
delete from enrollments
where
    id in (
        select
            id
        from
            enrollments
        where
            student_email ilike '%@test.com%'
    );

-- reporting:
---  Count the number of enrollments grouped by category:
select
    category,
    count(0)
from
    enrollments
group by
    category;

--- Calculate the average `completion_percentage` grouped by `course_title`, ordered from lowest to highest:
select
    course_title,
    avg(completion_percentage)
from
    enrollments
group by
    course_title
order by
    avg(completion_percentage) asc;

--- Show only the courses with **more than 3 enrollments**:
select
    course_title,
    count(course_title)
from
    enrollments
group by
    course_title
having
    count(course_title) > 3;

--- Calculate total revenue (`SUM` of `monthly_fee_paid`) grouped by `category`, ordered from highest to lowest:
select
    category,
    sum(monthly_fee_paid)
from
    enrollments
group by
    category
order by
    sum(monthly_fee_paid) desc;