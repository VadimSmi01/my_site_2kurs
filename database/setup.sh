#!/bin/bash

# Скрипт для создания базы данных PostgreSQL
# Использование: ./database/setup.sh [username] [password]

DB_NAME="my_site"
DB_USER="${1:-vadimsmirnov}"
DB_PASSWORD="${2:-123456}"

echo "========================================="
echo "Настройка базы данных PostgreSQL"
echo "========================================="
echo ""
echo "Имя базы данных: $DB_NAME"
echo "Пользователь: $DB_USER"
echo ""

# Проверка наличия PostgreSQL
if ! command -v psql &> /dev/null; then
    echo "❌ PostgreSQL не установлен!"
    echo "Установите PostgreSQL: https://www.postgresql.org/download/"
    exit 1
fi

echo "✅ PostgreSQL найден"
echo ""

# Создание базы данных
echo "Создание базы данных..."
psql -U postgres -c "CREATE DATABASE $DB_NAME;" 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✅ База данных '$DB_NAME' создана успешно"
elif [ $? -eq 2 ]; then
    echo "⚠️  База данных '$DB_NAME' уже существует или ошибка доступа"
    echo "Попробуйте выполнить вручную:"
    echo "  psql -U postgres -c \"CREATE DATABASE $DB_NAME;\""
else
    echo "❌ Ошибка при создании базы данных"
    echo "Попробуйте выполнить вручную:"
    echo "  psql -U postgres"
    echo "  CREATE DATABASE $DB_NAME;"
    exit 1
fi

echo ""
echo "========================================="
echo "Настройка завершена!"
echo "========================================="
echo ""
echo "Теперь настройте application.properties:"
echo "  spring.datasource.username=$DB_USER"
echo "  spring.datasource.password=$DB_PASSWORD"
echo ""
echo "Запустите приложение: ./gradlew bootRun"
echo ""

