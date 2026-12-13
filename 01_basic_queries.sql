-- 1. Tüm çalışanları listeleme
SELECT *
FROM employees;


-- 2. Çalışanların belirli bilgilerini görüntüleme
SELECT
    first_name,
    last_name,
    hire_date
FROM employees;
-- 1. Çalışan, pozisyon ve departman bilgileri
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


-- 2. Adayların başvuru detayları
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


-- 3. Mülakat raporu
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
-- 1. Departmanlara göre çalışan sayısı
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


-- 2. Departmanlara göre ortalama maaş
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


-- 3. Pozisyonlara göre başvuru sayısı
SELECT
    p.position_name,
    COUNT(a.application_id) AS application_count
FROM positions p
LEFT JOIN applications a
    ON p.position_id = a.position_id
GROUP BY p.position_name
ORDER BY application_count DESC;


-- 4. Başvuru kaynaklarına göre başvuru sayısı
SELECT
    application_source,
    COUNT(application_id) AS total_applications
FROM applications
GROUP BY application_source
ORDER BY total_applications DESC;


-- 5. Başvuru durumlarına göre dağılım
SELECT
    status,
    COUNT(application_id) AS total_applications
FROM applications
GROUP BY status
ORDER BY total_applications DESC;


-- 6. Mülakat sonuçlarının dağılımı
SELECT
    result,
    COUNT(interview_id) AS total_interviews
FROM interviews
GROUP BY result
ORDER BY total_interviews DESC;


-- 7. İşten ayrılma türlerine göre dağılım
SELECT
    exit_type,
    COUNT(exit_id) AS total_exits
FROM employee_exits
GROUP BY exit_type
ORDER BY total_exits DESC;


-- 8. Eğitim seviyesine göre aday ve deneyim analizi
SELECT
    education_level,
    COUNT(candidate_id) AS total_candidates,
    ROUND(AVG(experience_years), 2) AS average_experience
FROM candidates
GROUP BY education_level
ORDER BY total_candidates DESC;
-- 1. Mülakat başarı oranı
SELECT
    COUNT(*) FILTER (WHERE result = 'Passed') AS passed_interviews,
    COUNT(*) FILTER (WHERE result = 'Failed') AS failed_interviews,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE result = 'Passed')
        / NULLIF(
            COUNT(*) FILTER (
                WHERE result IN ('Passed', 'Failed')
            ), 0
        ),
        2
    ) AS success_rate
FROM interviews;


-- 2. İşten ayrılan çalışanların yüzdesi
SELECT
    COUNT(DISTINCT ee.employee_id) AS exited_employees,
    COUNT(DISTINCT e.employee_id) AS total_employees,
    ROUND(
        100.0 * COUNT(DISTINCT ee.employee_id)
        / NULLIF(COUNT(DISTINCT e.employee_id), 0),
        2
    ) AS exit_percentage
FROM employees e
LEFT JOIN employee_exits ee
    ON e.employee_id = ee.employee_id;


-- 3. Ortalama mülakata ulaşma süresi
SELECT
    ROUND(
        AVG(i.interview_date::date - a.application_date),
        2
    ) AS average_days_to_interview
FROM applications a
JOIN interviews i
    ON a.application_id = i.application_id;


-- 4. Pozisyonlara göre kabul edilen aday sayısı
SELECT
    p.position_name,
    COUNT(a.application_id) AS accepted_candidates
FROM positions p
JOIN applications a
    ON p.position_id = a.position_id
WHERE a.status = 'Accepted'
GROUP BY p.position_name
ORDER BY accepted_candidates DESC;
