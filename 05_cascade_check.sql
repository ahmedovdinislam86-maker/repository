-- Проверка каскада на тестовых записях (основные данные не затрагиваются).
-- Выполнять по одному запросу, делать скриншоты.
INSERT INTO laboratories (lab_name, activity_type, head_name, workplaces_count, has_project_equipment, department_number)
VALUES ('Тестовая лаборатория', 'Учебная', 'Тестов Т.Т.', 10, FALSE, 1);

INSERT INTO schedule (group_number, lab_id, discipline, day_of_week, pair_number)
SELECT 'ТЕСТ-1', lab_id, 'Тест', 6, 8 FROM laboratories WHERE lab_name = 'Тестовая лаборатория';

-- Каскадное обновление:
UPDATE laboratories SET lab_id = 1000 WHERE lab_name = 'Тестовая лаборатория';
SELECT * FROM schedule WHERE group_number = 'ТЕСТ-1';   -- lab_id стал 1000

-- Каскадное удаление:
DELETE FROM laboratories WHERE lab_id = 1000;
SELECT * FROM schedule WHERE group_number = 'ТЕСТ-1';   -- пусто
