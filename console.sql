--1

SELECT s.full_name "Tên sinh viên", c.course_name "Môn học", e.score "Điểm"
FROM students s
    JOIN enrollments e
        ON s.student_id = e.student_id
    JOIN courses c
        ON c.course_id = e. course_id;

--2
SELECT s.full_name, avg(e.score), max(e.score),min(e.score)
FROM students s
    JOIN enrollments e
        ON s.student_id = e.student_id
GROUP BY s.student_id;

--3
SELECT s.major, avg(e.score)
FROM students s
    JOIN enrollments e
        ON s.student_id = e.student_id
GROUP BY s.student_id
HAVING avg(e.score) > 7.5
ORDER BY avg(e.score)

--4
SELECT s.full_name "Tên sinh viên", c.course_name "Môn học", c.credit "Số tín chỉ", e.score "Điểm"
FROM students s
         JOIN enrollments e
              ON s.student_id = e.student_id
         JOIN courses c
              ON c.course_id = e. course_id;

--5
SELECT s.full_name, avg(e.score)
FROM students s
    JOIN enrollments e
        ON s.student_id = e.student_id
GROUP BY s.student_id
HAVING avg(e.score) > (SELECT avg(e.score) FROM enrollments e)
