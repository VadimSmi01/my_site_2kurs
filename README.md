# My Site - Spring Boot Application

Веб-приложение на Spring Framework для управления пользователями, товарами и заказами.

## Требования

- Java 17 или выше
- PostgreSQL
- Gradle 7.x или выше

## Структура проекта

### Domain сущности (3 связанные сущности):
1. **User** - пользователи системы
2. **Product** - товары
3. **Order** - заказы (связывает User и Product через OrderItem)

### Основные компоненты:

- **Security**: Spring Security с авторизацией и ролями (ADMIN, USER)
- **Repository**: Spring Data JPA репозитории
- **Service**: Бизнес-логика
- **Controller**: REST API и MVC контроллеры
- **Frontend**: Thymeleaf шаблоны

## Запуск приложения

1. Соберите проект:
```bash
./gradlew build
```

2. Запустите приложение:
```bash
./gradlew bootRun
```

Или используйте IDE для запуска класса `MySiteApplication`.

3. Откройте в браузере: http://localhost:8080

## Функциональность

### Для неавторизованных пользователей:
- Просмотр каталога товаров (`/catalog`)
- Просмотр деталей товара (`/catalog/{id}`)
- REST API для получения списка товаров (`/api/products`)
- Регистрация (`/register`)
- Вход в систему (`/login`)

### Для авторизованных пользователей:
- Все функции неавторизованных пользователей
- Выход из системы (`/logout`)

### Для администраторов:
- Управление пользователями (CRUD) (`/admin/users`)
- Управление товарами (CRUD) (`/admin/products`)
- Управление заказами (`/admin/orders`)
- Панель администратора (`/admin`)

## API Endpoints

### Публичные (не требуют авторизации):
- `GET /api/products` - получить список всех товаров
- `GET /api/products/{id}` - получить товар по ID

## Структура базы данных

Приложение автоматически создаст таблицы при первом запуске (благодаря `spring.jpa.hibernate.ddl-auto=update`):

- `users` - пользователи
- `products` - товары
- `orders` - заказы
- `order_items` - позиции заказов

## Создание первого администратора

При первом запуске приложения автоматически создается администратор:
- **Логин**: `admin`
- **Пароль**: `admin123`
- **Email**: `admin@example.com`

## Технологии

- Spring Boot 3.2.0
- Spring Security
- Spring Data JPA
- Thymeleaf
- PostgreSQL
- Bootstrap 5

