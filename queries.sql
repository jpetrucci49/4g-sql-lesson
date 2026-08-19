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