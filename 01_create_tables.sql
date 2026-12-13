CREATE TABLE departments (
    department_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);
CREATE TABLE positions (
    position_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    position_name VARCHAR(100) NOT NULL,
    employment_type VARCHAR(30),
    salary_min NUMERIC(12,2),
    salary_max NUMERIC(12,2),
    CHECK (
        salary_min IS NULL
        OR salary_max IS NULL
        OR salary_max >= salary_min
    )
);
CREATE TABLE employees (
    employee_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    position_id INTEGER NOT NULL REFERENCES positions(position_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE,
    phone VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2),
    employment_status VARCHAR(20) NOT NULL DEFAULT 'Active',
    CHECK (salary IS NULL OR salary >= 0),
    CHECK (employment_status IN ('Active', 'On Leave', 'Terminated'))
);
CREATE TABLE candidates (
    candidate_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(20),
    education_level VARCHAR(50),
    experience_years NUMERIC(4,1),
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    CHECK (experience_years IS NULL OR experience_years >= 0)
);
CREATE TABLE applications (
    application_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    candidate_id INTEGER NOT NULL REFERENCES candidates(candidate_id),
    position_id INTEGER NOT NULL REFERENCES positions(position_id),
    application_date DATE NOT NULL DEFAULT CURRENT_DATE,
    application_source VARCHAR(50),
    status VARCHAR(30) NOT NULL DEFAULT 'Applied',
    CHECK (status IN (
        'Applied',
        'Under Review',
        'Interview',
        'Accepted',
        'Rejected'
    ))
);
CREATE TABLE interviews (
    interview_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    application_id INTEGER NOT NULL REFERENCES applications(application_id),
    interview_date TIMESTAMP NOT NULL,
    interview_type VARCHAR(30),
    interviewer_name VARCHAR(100),
    result VARCHAR(30),
    feedback TEXT,
    CHECK (
        result IS NULL
        OR result IN ('Passed', 'Failed', 'Pending')
    )
);
CREATE TABLE employee_exits (
    exit_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employee_id INTEGER NOT NULL UNIQUE REFERENCES employees(employee_id),
    exit_date DATE NOT NULL,
    exit_reason VARCHAR(100),
    exit_type VARCHAR(30),
    CHECK (exit_type IS NULL OR exit_type IN (
        'Resignation',
        'Termination',
        'Retirement',
        'Contract End'
    ))
);