# Transport Management Service

Веб-приложение для учёта автобусов, маршрутов и расписания с картой (OpenStreetMap / Leaflet), регистрацией по email и админ-панелью на Spring Boot.

## Возможности

- **Карта** — линии маршрутов и демо-позиции автобусов «В рейсе».
- **Автобусы, маршруты, расписание** — CRUD через REST API и интерфейс на чистом HTML/JS.
- **Пользователи** — вход, выход, регистрация с кодом на почту (Spring Security).
- **Админка** (`/admin/`) — пользователи, роли, тест SMTP (только для `ROLE_ADMIN`).
- **База данных** — H2 (файл `./data/transportdb` в корне запуска), консоль `/h2-console`.

## Требования

- **JDK 17**
- **Maven** (или используйте `mvnw.cmd` / `./mvnw` из корня проекта)

## Запуск

**Важно:** не запускайте `login.html` / `index.html` из **корня репозитория** кнопкой Run — это только подсказки. Нужен класс Java `TransportManagementApplication` или Maven.

### IntelliJ IDEA

1. Откройте проект как **Maven**.
2. **Правильный способ:** Run → **TransportManagementApplication** (конфигурация из `.run/` или создайте: главный класс `com.transport.transportmanagement.TransportManagementApplication`).
3. **Не используйте** тип конфигурации «Shell Script» с файлом `mvnw` и интерпретатором `/bin/sh` — на Windows это вызывает ошибку **Interpreter not found**. На Windows есть только **`mvnw.cmd`**, а не оболочка Unix.
4. Альтернатива: Maven-панель → **spring-boot:run** или двойной щелчок по **`run-app.cmd`** в проводнике / запуск из терминала: `run-app.cmd`.

### Если видите «Interpreter not found» в конфигурации `mvnw`

Вы выбрали Unix-скрипт `mvnw` с интерпретатором `sh`. На Windows удалите эту конфигурацию и запускайте так:

- **Spring Boot:** класс `TransportManagementApplication`, или  
- **Maven:** цель `spring-boot:run`, или  
- **`run-app.cmd`** в корне проекта.

### Если при втором запуске ошибка про базу H2 («database may be already in use»)

Закройте предыдущий экземпляр приложения (Stop в IDE). В `application.properties` включён `AUTO_SERVER=TRUE`, чтобы при разработке реже возникал конфликт файла БД; всё равно не запускайте два сервера на одном порту **8080** одновременно.

### VS Code / Cursor

1. Установите расширение **Extension Pack for Java**.
2. **Run and Debug** → конфигурация **TransportManagementApplication (Spring Boot)** (`/.vscode/launch.json`).
3. Либо терминал: **Terminal → Run Task → spring-boot:run**.

### Терминал

```bash
./mvnw spring-boot:run
```

Windows:

```text
mvnw.cmd spring-boot:run
```

Приложение: **http://localhost:8080/**

- Вход: **http://localhost:8080/login.html**
- Регистрация: **http://localhost:8080/register.html**

## Учётная запись администратора (создаётся при первом старте)

| Поле   | Значение        |
|--------|-----------------|
| Email  | `admin@admin.local` |
| Пароль | `admin`         |

Сразу смените пароль в продакшене и не храните секреты в репозитории.

## Почта (регистрация и тест из админки)

1. Скопируйте `application-local.properties.example` в `application-local.properties` в **корне проекта** (файл в `.gitignore`).
2. Укажите `spring.mail.password` или переменную окружения `MAIL_PASSWORD`.
3. Параметры SMTP по умолчанию настроены под Mail.ru в `src/main/resources/application.properties` — при необходимости замените хост и пользователя.

## Стек

- Spring Boot 4, Spring MVC, Spring Data JPA, Spring Security
- Thymeleaf (админ-шаблоны)
- H2, Lombok
- Leaflet, шрифты Google Fonts

## Структура фронтенда

Актуальные страницы и стили лежат в **`src/main/resources/static/`**. Файлы `index.html` / `login.html` в корне репозитория — заглушки-редиректы для удобства; в работу приложения они не входят.

## Сборка JAR

```bash
./mvnw -q package
java -jar target/transport-management-0.0.1-SNAPSHOT.jar
```

---

*Учебный проект — Transport Management Service.*
