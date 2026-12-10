-- Таблица schedule (создание SQL-запросом, внешний ключ с каскадом)
CREATE TABLE schedule (
    schedule_id  SERIAL PRIMARY KEY,
    group_number VARCHAR(20) NOT NULL,
    lab_id       INT NOT NULL,
    discipline   VARCHAR(100) NOT NULL,
    day_of_week  SMALLINT NOT NULL CHECK (day_of_week BETWEEN 1 AND 6),
    pair_number  SMALLINT NOT NULL CHECK (pair_number BETWEEN 1 AND 8),
    UNIQUE (lab_id, day_of_week, pair_number),
    FOREIGN KEY (lab_id) REFERENCES laboratories (lab_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
