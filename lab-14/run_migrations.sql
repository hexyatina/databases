-- Журнал версіонування та демонстрація пропуску вже виконаних міграцій
DROP SCHEMA IF EXISTS college CASCADE;
CREATE SCHEMA college;

CREATE TABLE college.schema_migrations (
    version VARCHAR(20) PRIMARY KEY,
    description TEXT NOT NULL,
    applied_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Застосування V1
\i lab-14/migrations/V1__init.sql
INSERT INTO college.schema_migrations (version, description) VALUES ('V1', 'init schema');

-- Наповнимо 1 підрозділом і 1 курсом до V2, щоб перевірити безпечне додавання NOT NULL
INSERT INTO college.departments (code, name) VALUES ('IT', 'Інформаційні технології');
INSERT INTO college.courses (department_id, code, title, credits, tuition_fee)
VALUES (1, 'DB', 'Бази даних', 4, 4200.00);

-- Застосування V2
\i lab-14/migrations/V2__add_teacher_id.sql
INSERT INTO college.schema_migrations (version, description) VALUES ('V2', 'add teacher_id to courses');

-- Застосування V3
\i lab-14/migrations/V3__drop_status.sql
INSERT INTO college.schema_migrations (version, description) VALUES ('V3', 'replace status with is_completed');

-- Імітація повторного запуску: перевірка, чи версія вже у schema_migrations
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM college.schema_migrations WHERE version = 'V2') THEN
        RAISE NOTICE 'Міграція V2 вже застосована — пропускаємо.';
    END IF;
END $$;

SELECT version, description, applied_at FROM college.schema_migrations ORDER BY version;
