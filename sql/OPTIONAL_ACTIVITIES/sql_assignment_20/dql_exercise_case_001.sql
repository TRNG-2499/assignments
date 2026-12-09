-- sql/OPTIONAL_ACTIVITIES/sql_assignment_20/dql_exercise_case_001.sql

SELECT Student.student_id AS sid,
Student.student_name AS name,
    CASE
        WHEN TestEvent.test_score >= TestConfig.pass_mark
        THEN Student.student_name
        ELSE NULL
    END AS name,
TestEvent.test_score AS score
FROM Student
JOIN TestEvent
ON Student.student_id=TestEvent.student_id
JOIN TestConfig
ON TestEvent.test_id=TestConfig.test_id
WHERE TestConfig.test_name='Introductory SQL'
ORDER BY score DESC;

-- SG
SELECT Student.student_id AS sid,
Student.student_name AS name,
    CASE
        WHEN TestEvent.test_score >= TestConfig.pass_mark 
        THEN Student.student_name
        ELSE NULL
    END AS name,
TestEvent.test_score AS score
FROM Student
JOIN TestEvent
ON Student.student_id=TestEvent.student_id
JOIN TestConfig
ON TestEvent.test_id=TestConfig.test_id
ORDER BY TestConfig.test_name, TestEvent.test_score DESC;