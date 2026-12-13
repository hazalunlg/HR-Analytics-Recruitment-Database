-- 1. Employee, Position and Department Analysis

SELECT
    e.first_name,
    e.last_name,
    p.position_name,
    d.department_name,
    e.salary
FROM employees e
JOIN positions p
    ON e.position_id = p.position_id
JOIN departments d
    ON p.department_id = d.department_id;

-- 2. Candidate Application Analysis

SELECT
    c.first_name,
    c.last_name,
    p.position_name,
    a.application_date,
    a.application_source,
    a.status
FROM applications a
JOIN candidates c
    ON a.candidate_id = c.candidate_id
JOIN positions p
    ON a.position_id = p.position_id
ORDER BY a.application_date DESC;

-- 3. Interview Analysis

SELECT
    c.first_name,
    c.last_name,
    p.position_name,
    i.interview_date,
    i.interview_type,
    i.interviewer_name,
    i.result
FROM interviews i
JOIN applications a
    ON i.application_id = a.application_id
JOIN candidates c
    ON a.candidate_id = c.candidate_id
JOIN positions p
    ON a.position_id = p.position_id
ORDER BY i.interview_date DESC;

