-- Практична робота №5: Первинне налаштування СКБД і створення навчальної бази
-- Виконується від імені суперкористувача postgres

DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'zinenko') THEN
        CREATE ROLE zinenko WITH LOGIN PASSWORD 'college_pass' CREATEDB;
    END IF;
END $$;

-- Створення бази даних college (якщо виконується у psql, можна запустити окремо):
-- CREATE DATABASE college OWNER zinenko ENCODING 'UTF8';

CREATE SCHEMA IF NOT EXISTS college AUTHORIZATION zinenko;

SELECT version();
SELECT current_database();
SELECT current_user;
SELECT schema_name FROM information_schema.schemata WHERE schema_name = 'college';
