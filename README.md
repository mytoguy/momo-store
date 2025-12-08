# Momo Store aka «Пельменная №2»

<img width="900" alt="image" src="https://user-images.githubusercontent.com/9394918/167876466-2c530828-d658-4efe-9064-825626cc6db5.png">

## Локальный запуск

- Backend  
cd backend
go run ./cmd/api

- Frontend  
cd frontend
npm install
npm run build

- Nginx  
В каталоге `./frontend` есть файл `nginx.conf`.  
Его содержимое нужно скопировать в основной конфигурационный файл nginx.  
В конфиге настроен reverse proxy на backend.

## Запуск в Docker на сервере

В корне репозитория:

docker-compose up -d

Нужны переменные окружения:

- `VERSION` — любое значение (тег образа)
- `CI_REGISTRY_USER` — логин в Container Registry
- `CI_REGISTRY_PASSWORD` — пароль в Container Registry
- `CI_REGISTRY_IMAGE` — путь к образам в Container Registry
- `VUE_APP_API_URL` — например, `http://localhost:8081`

Поднимаются сервисы:

- `backend` (порт 8081)
- `frontend` (порт 8080)

Web UI:

- Главная: <http://158.160.196.209:8080/catalog>  
- Главная: <http://158.160.196.209:8080>

## Monitoring

Запуск стека мониторинга вручную в папке `./monitor`:

cd monitor
docker-compose up -d

Сервисы:

- **Prometheus** — <http://158.160.196.209:9090>  
  Собирает метрики backend’а с `/metrics` (заказы, запросы, время ответа) и следит за доступностью сервиса.

- **Grafana** — <http://158.160.196.209:3000>  
  Подключена к Prometheus как data source. Используются дашборды по нагрузке (RPS, latency) и бизнес‑метрикам (количество заказов, просмотры товаров).

- **Alertmanager** — <http://158.160.196.209:9093>  
  Контейнер поднимается и работает, но правила алертов пока не настроены.

### Связь Monitoring и Momo‑store

- Приложение и стек мониторинга находятся в одной docker‑сети `monitoring`.
- Не важно, что запускается первым — Momo‑store через CI/CD или Monitoring на сервере, сеть `monitoring` будет общей для всех сервисов.

## Возможные проблемы

Иногда на стадии deploy контейнер может создаться с некорректным именем. В этом случае:

docker ps -a # посмотреть список контейнеров
docker rm <имя_контейнера> # удалить проблемный контейнер


После удаления контейнера деплой или `docker-compose up -d` можно запускать повторно.
