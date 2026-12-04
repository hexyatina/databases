-- V3__drop_status.sql: Видалення стовпця status із enrollments та заміна на boolean is_completed
ALTER TABLE college.enrollments ADD COLUMN is_completed BOOLEAN NOT NULL DEFAULT FALSE;
UPDATE college.enrollments SET is_completed = (status = 'completed');
ALTER TABLE college.enrollments DROP COLUMN status;
