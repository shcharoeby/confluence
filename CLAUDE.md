# Confluence — домашний BookStack

## Структура

```
confluence/
├── docker-compose.yml   # BookStack + MariaDB, restart: always
├── setup.sh             # Первый запуск + смена пароля админа
├── .env                 # Пароль админа (не в git)
└── .gitignore
```

## Управление

```bash
# Первый запуск (меняет пароль дефолтного admin)
./setup.sh

# Обычный старт/стоп
docker compose up -d
docker compose down

# Логи
docker compose logs -f bookstack
docker compose logs -f bookstack_db
```

## Доступ

- URL: http://localhost:6875
- Логин: admin@admin.com
- Пароль: в `.env` → BOOKSTACK_ADMIN_PASSWORD

## Данные

Хранятся в Docker named volumes:
- `bookstack_data` — файлы приложения, загруженные медиа
- `bookstack_db_data` — база данных MariaDB

## Правила

- `.env` не коммитить (в .gitignore)
- При добавлении новых пользователей — через Settings → Users в веб-интерфейсе
- `restart: always` обеспечивает автозапуск при старте Docker Desktop
