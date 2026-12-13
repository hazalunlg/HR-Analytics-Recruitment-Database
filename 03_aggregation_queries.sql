
-- 1. Department Employee Count
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN positions p
    ON d.department_id = p.department_id
LEFT JOIN employees e
    ON p.position_id = e.position_id
GROUP BY d.department_name
ORDER BY employee_count DESC;


-- 2. Average Salary by Department
SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM departments d
LEFT JOIN positions p
    ON d.department_id = p.department_id
LEFT JOIN employees e
    ON p.position_id = e.position_id
GROUP BY d.department_name
ORDER BY average_salary DESC NULLS LAST;


-- 3. Applications by Position
SELECT
    p.position_name,
    COUNT(a.application_id) AS application_count
FROM positions p
LEFT JOIN applications a
    ON p.position_id = a.position_id
GROUP BY p.position_name
ORDER BY application_count DESC;


-- 4. Applications by Source
SELECT
    application_source,
    COUNT(application_id) AS application_count
FROM applications
GROUP BY application_source
ORDER BY application_count DESC;


-- 5. Applications by Status
SELECT
    status,
    COUNT(application_id) AS application_count
FROM applications
GROUP BY status
ORDER BY application_count DESC;


-- 6. Interview Results Distribution
SELECT
    result,
    COUNT(interview_id) AS interview_count
FROM interviews
GROUP BY result
ORDER BY interview_count DESC;


-- 7. Employee Exits by Type
SELECT
    exit_type,
    COUNT(exit_id) AS exit_count
FROM employee_exits
GROUP BY exit_type
ORDER BY exit_count DESC;


-- 8. Candidates by Education Level
SELECT
    education_level,
    COUNT(candidate_id) AS candidate_count,
    ROUND(AVG(experience_years), 2) AS average_experience
FROM candidates
GROUP BY education_level
ORDER BY candidate_count DESC;


-- 1. Interview Success Rate
SELECT
    COUNT(*) FILTER (WHERE result = 'Passed') AS passed_interviews,
    COUNT(*) FILTER (WHERE result = 'Failed') AS failed_interviews,
    ROUND(
        COUNT(*) FILTER (WHERE result = 'Passed') * 100.0 /
        NULLIF(
            COUNT(*) FILTER (WHERE result IN ('Passed', 'Failed')),
            0
        ),
        2
    ) AS success_rate
FROM interviews;


-- 2. Employee Exit Percentage
SELECT
    COUNT(*) AS total_employees,
    COUNT(*) FILTER (
        WHERE employment_status = 'Terminated'
    ) AS exited_employees,
    ROUND(
        COUNT(*) FILTER (
            WHERE employment_status = 'Terminated'
        ) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS exit_percentage
FROM employees;


-- 3. Average Time to Interview
SELECT
    ROUND(
        AVG(i.interview_date::DATE - a.application_date),
        2
    ) AS average_days_to_interview
FROM applications a
JOIN interviews i
    ON a.application_id = i.application_id;


-- 4. Accepted Applicants by Position
SELECT
    p.position_name,
    COUNT(a.application_id) AS accepted_applicants
FROM applications a
JOIN positions p
    ON a.position_id = p.position_id
WHERE a.status = 'Accepted'
GROUP BY p.position_name
ORDER BY accepted_applicants DESC;

