-- SQL скрипт для создания базы данных my_site
-- Выполните этот скрипт в DBeaver или psql

-- Создание базы данных
CREATE DATABASE my_site
    WITH 
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.UTF-8'
    LC_CTYPE = 'en_US.UTF-8'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1;

-- Примечание: 
-- Таблицы (users, products, orders, order_items) будут созданы 
-- автоматически Spring Boot при первом запуске приложения
-- благодаря настройке spring.jpa.hibernate.ddl-auto=update

