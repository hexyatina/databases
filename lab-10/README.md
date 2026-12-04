# Практична робота №10. Реалізація цілісності даних: ключі та обмеження

**Виконав:** Зіненко Артем, група ІПЗ-42

## 1. Скрипт та демонстрація `RESTRICT` і `CASCADE`
Скрипт із усіма шістьма типами обмежень збережено у [constraints.sql](./constraints.sql). У схемі `integrity_demo` створено таблиці `departments`, `courses` та `course_modules`.

Для `courses.department_id` використано `ON DELETE RESTRICT`: при спробі видалити підрозділ `IT`, який має курси, PostgreSQL заборонив видалення. Для `course_modules.course_id` задано `ON DELETE CASCADE`: після видалення курсу `1` обидва його модулі з `course_modules` зникли автоматично, що підтверджено переходом лічильника з `2` до `0`.

Також перевірено `UNIQUE` разом із `NULL`: у `integrity_demo.courses` успішно вставлено два рядки з `code = NULL`, бо у стандарті SQL `NULL` означає невідоме значення і не дорівнює іншому `NULL`. Значення `DEFAULT 1000.00` спрацювало тоді, коли стовпець `tuition_fee` не вказали у `INSERT`.

## 2. Таблиця перевірки порушення обмежень

| Обмеження | Команда, що його порушує | Повідомлення PostgreSQL |
|---|---|---|
| `PRIMARY KEY` | `INSERT INTO integrity_demo.departments (department_id, code, name) OVERRIDING SYSTEM VALUE VALUES (1, 'NEW', 'Тест PK');` | `duplicate key value violates unique constraint "departments_pkey"` |
| `FOREIGN KEY` (вставка) | `INSERT INTO integrity_demo.courses (department_id, code, title, credits) VALUES (999, 'BAD3', 'Курс', 4);` | `insert or update on table "courses" violates foreign key constraint "courses_department_id_fkey"` |
| `FOREIGN KEY (RESTRICT)` | `DELETE FROM integrity_demo.departments WHERE department_id = 1;` | `update or delete on table "departments" violates foreign key constraint "courses_department_id_fkey"` |
| `UNIQUE` | `INSERT INTO integrity_demo.departments (code, name) VALUES ('IT', 'Дубль');` | `duplicate key value violates unique constraint "departments_code_key"` |
| `NOT NULL` | `INSERT INTO integrity_demo.courses (department_id, code, title, credits) VALUES (1, 'BAD1', NULL, 3);` | `null value in column "title" of relation "courses" violates not-null constraint` |
| `CHECK` | `INSERT INTO integrity_demo.courses (department_id, code, title, credits) VALUES (1, 'BAD2', 'Курс', 50);` | `new row for relation "courses" violates check constraint "courses_credits_check"` |

## 3. Відповіді на питання для захисту
1. **Як `CHECK` взаємодіє з `NULL`?** Обмеження `CHECK` пропускає значення `NULL`, адже перевірка вважається проваленою лише коли умова повертає `FALSE`, а не `UNKNOWN`.
2. **Коли доцільний `CASCADE`, а коли `RESTRICT`?** `CASCADE` підходить для залежних деталей на кшталт позицій у чеку чи модулів курсу, які без батька не мають сенсу; `RESTRICT` захищає важливі довідники й історичні дані від випадкового стирання.
3. **Чому `UNIQUE` допускає кілька `NULL`?** Бо в реляційній алгебрі `NULL` не дорівнює іншому `NULL`, отже два порожніх значення не вважаються дублікатами.
4. **Що захищає `FOREIGN KEY`?** Посилальну цілісність даних — гарантує, що жоден запис у дочірній таблиці не посилається на неіснуючий рядок у батьківській.
