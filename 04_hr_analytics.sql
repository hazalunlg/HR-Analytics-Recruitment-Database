
-- 1. Interview Success Rate
-- Sonuçlanan mülakatlar arasındaki başarı oranı

SELECT
    COUNT(*) FILTER (WHERE result = 'Passed') AS passed_interviews,
    COUNT(*) FILTER (WHERE result = 'Failed') AS failed_interviews,
    ROUND(
        COUNT(*) FILTER (WHERE result = 'Passed') * 100.0 /
        NULLIF(
            COUNT(*) FILTER (
                WHERE result IN ('Passed', 'Failed')
            ),
            0
        ),
        2
    ) AS success_rate
FROM interviews;


-- 2. Employee Exit Percentage
-- Ayrılan çalışanların toplam çalışanlara oranı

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
-- Başvuru ile mülakat arasındaki ortalama gün sayısı

SELECT
    ROUND(
        AVG(i.interview_date::DATE - a.application_date),
        2
    ) AS average_days_to_interview
FROM applications a
JOIN interviews i
    ON a.application_id = i.application_id;


-- 4. Accepted Applicants by Position
-- Pozisyonlara göre kabul edilen aday sayısı

SELECT
    p.position_name,
    COUNT(a.application_id) AS accepted_applicants
FROM applications a
JOIN positions p
    ON a.position_id = p.position_id
WHERE a.status = 'Accepted'
GROUP BY p.position_name
ORDER BY accepted_applicants DESC;

