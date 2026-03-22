#!/usr/bin/env bash
set -e

# Загружаем переменные (пароль админа)
if [ -f .env ]; then
  set -a && source .env && set +a
fi

echo "==> Запускаем BookStack + MariaDB..."
docker compose up -d

echo "==> Ожидаем готовности BookStack (может занять 1-2 минуты)..."
until docker exec bookstack curl -sf http://localhost/login > /dev/null 2>&1; do
  echo "    ... ещё не готов, ждём 5 сек"
  sleep 5
done

echo "==> BookStack готов. Меняем пароль администратора..."
docker exec bookstack php /app/www/artisan bookstack:update-admin-account \
  --email="${BOOKSTACK_ADMIN_EMAIL}" \
  --password="${BOOKSTACK_ADMIN_PASSWORD}" \
  --name="Admin" 2>/dev/null || \
docker exec bookstack php /app/www/artisan bookstack:create-admin \
  --email="${BOOKSTACK_ADMIN_EMAIL}" \
  --name="Admin" \
  --password="${BOOKSTACK_ADMIN_PASSWORD}"

echo ""
echo "=========================================="
echo "  BookStack запущен!"
echo "  URL:      http://localhost:6875"
echo "  Email:    ${BOOKSTACK_ADMIN_EMAIL}"
echo "  Пароль:   ${BOOKSTACK_ADMIN_PASSWORD}"
echo "=========================================="
