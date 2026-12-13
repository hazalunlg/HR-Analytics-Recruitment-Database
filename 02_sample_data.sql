-- 1. DEPARTMENTS
INSERT INTO departments (department_name, location)
VALUES
('Human Resources', 'Ankara'),
('Information Technology', 'Ankara'),
('Finance', 'Istanbul'),
('Marketing', 'Ankara'),
('Operations', 'Istanbul');
-- 2. POSITIONS
INSERT INTO positions
(department_id, position_name, employment_type, salary_min, salary_max)
VALUES
(1, 'HR Specialist', 'Full-Time', 35000, 50000),
(2, 'Software Developer', 'Full-Time', 50000, 80000),
(2, 'Data Analyst', 'Full-Time', 45000, 70000),
(3, 'Financial Analyst', 'Full-Time', 40000, 65000),
(4, 'Marketing Specialist', 'Full-Time', 35000, 55000),
(5, 'Operations Specialist', 'Full-Time', 35000, 50000);
-- 3. EMPLOYEES
INSERT INTO employees
(position_id, first_name, last_name, hire_date, salary)
VALUES
(1, 'Ayşe', 'Yılmaz', '2023-03-15', 42000),
(2, 'Mehmet', 'Demir', '2022-06-10', 65000),
(3, 'Elif', 'Kaya', '2024-01-20', 58000),
(4, 'Can', 'Şahin', '2021-09-05', 52000),
(5, 'Zeynep', 'Arslan', '2023-11-12', 45000),
(2, 'Burak', 'Çelik', '2024-04-01', 70000),
(1, 'Deniz', 'Aydın', '2022-02-18', 46000);
-- 4. CANDIDATES
INSERT INTO candidates
(first_name, last_name, email, phone, education_level, experience_years)
VALUES
('Ahmet', 'Yıldız', 'ahmet.yildiz@example.com', '05321111111', 'Bachelor', 2.5),
('Ece', 'Kurt', 'ece.kurt@example.com', '05322222222', 'Bachelor', 1.0),
('Mert', 'Acar', 'mert.acar@example.com', '05323333333', 'Master', 4.0),
('Selin', 'Koç', 'selin.koc@example.com', '05324444444', 'Bachelor', 3.0),
('Emre', 'Öztürk', 'emre.ozturk@example.com', '05325555555', 'Master', 5.0),
('Derya', 'Şen', 'derya.sen@example.com', '05326666666', 'Bachelor', 0.5),
('Burcu', 'Aslan', 'burcu.aslan@example.com', '05327777777', 'Bachelor', 2.0);
-- 5. APPLICATIONS
INSERT INTO applications
(candidate_id, position_id, application_date, application_source, status)
VALUES
(1, 3, '2026-11-20', 'LinkedIn', 'Applied'),
(2, 1, '2026-11-21', 'Company Website', 'Under Review'),
(3, 2, '2026-11-22', 'Career Fair', 'Interview'),
(4, 4, '2026-11-23', 'LinkedIn', 'Rejected'),
(5, 3, '2026-11-24', 'Referral', 'Accepted'),
(6, 5, '2026-11-25', 'Company Website', 'Applied'),
(7, 6, '2026-11-26', 'LinkedIn', 'Under Review');
-- 6. INTERVIEWS
INSERT INTO interviews
(application_id, interview_date, interview_type, interviewer_name, result, feedback)
VALUES
(3, '2026-11-28 10:00:00', 'Technical', 'Ayşe Demir', 'Passed', 'Strong SQL and analytical skills.'),
(5, '2026-11-29 14:00:00', 'HR', 'Mehmet Yılmaz', 'Passed', 'Good communication and team fit.'),
(2, '2026-11-30 11:30:00', 'HR', 'Zeynep Kaya', 'Pending', 'Initial interview completed.');
-- 7. EMPLOYEE EXITS

UPDATE employees
SET employment_status = 'Terminated'
WHERE employee_id IN (4, 6);
INSERT INTO employee_exits
(employee_id, exit_date, exit_reason, exit_type)
VALUES
(4, '2026-10-15', 'Career change', 'Resignation'),
(6, '2026-11-10', 'End of contract', 'Contract End');
