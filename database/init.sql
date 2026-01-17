-- Создание базы данных для проекта My Site
-- Выполните этот скрипт от имени пользователя postgres или суперпользователя

-- Создание базы данных
CREATE DATABASE my_site
    WITH 
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.UTF-8'
    LC_CTYPE = 'en_US.UTF-8'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1;

-- Подключение к базе данных (выполните в отдельной сессии)
-- \c my_site

-- Примечание: Таблицы будут созданы автоматически Spring Boot при первом запуске
-- благодаря настройке spring.jpa.hibernate.ddl-auto=update

