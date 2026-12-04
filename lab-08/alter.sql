-- Практична робота №8: Демонстрація ALTER, TRUNCATE та DROP
ALTER TABLE college.courses ADD COLUMN description TEXT;
ALTER TABLE college.courses ALTER COLUMN description SET DEFAULT 'опис відсутній';
SELECT column_name, data_type, column_default
FROM information_schema.columns
WHERE table_schema = 'college' AND table_name = 'courses' AND column_name = 'description';
ALTER TABLE college.courses DROP COLUMN description;

-- Демонстрація різниці між TRUNCATE і DROP
CREATE TABLE college.temp_logs (
    log_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    note TEXT NOT NULL
);
INSERT INTO college.temp_logs (note) VALUES ('Тест 1'), ('Тест 2');
SELECT COUNT(*) AS before_truncate FROM college.temp_logs;

TRUNCATE TABLE college.temp_logs RESTART IDENTITY;
SELECT COUNT(*) AS after_truncate FROM college.temp_logs;

DROP TABLE college.temp_logs;

-- Спроба видалити таблицю, на яку посилається зовнішній ключ (викличе помилку):
-- DROP TABLE college.departments;
