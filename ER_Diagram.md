
# HR Analytics & Recruitment Database
## Entity Relationship Diagram

```mermaid
erDiagram

    DEPARTMENTS ||--o{ POSITIONS : has
    POSITIONS ||--o{ EMPLOYEES : employs
    POSITIONS ||--o{ APPLICATIONS : receives
    CANDIDATES ||--o{ APPLICATIONS : submits
    APPLICATIONS ||--o{ INTERVIEWS : has
    EMPLOYEES ||--o| EMPLOYEE_EXITS : may_have

    DEPARTMENTS {
        int department_id PK
        varchar department_name
        varchar location
    }

    POSITIONS {
        int position_id PK
        int department_id FK
        varchar position_name
        varchar employment_type
        numeric salary_min
        numeric salary_max
    }

    EMPLOYEES {
        int employee_id PK
        int position_id FK
        varchar first_name
        varchar last_name
        varchar email
        date hire_date
        numeric salary
        varchar employment_status
    }

    CANDIDATES {
        int candidate_id PK
        varchar first_name
        varchar last_name
        varchar email
        varchar education_level
        numeric experience_years
    }

    APPLICATIONS {
        int application_id PK
        int candidate_id FK
        int position_id FK
        date application_date
        varchar application_source
        varchar status
    }

    INTERVIEWS {
        int interview_id PK
        int application_id FK
        timestamp interview_date
        varchar interview_type
        varchar result
    }

    EMPLOYEE_EXITS {
        int exit_id PK
        int employee_id FK
        date exit_date
        varchar exit_reason
        varchar exit_type
    }
```
