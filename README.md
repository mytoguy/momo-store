# Momo Store aka Пельменная №2

<img width="900" alt="image" src="https://user-images.githubusercontent.com/9394918/167876466-2c530828-d658-4efe-9064-825626cc6db5.png">

Локально для разработки:
    Backend: в backend/ через go run ./cmd/api
    Frontend: в frontend/ через npm install && npm built 
    nginx: 
        в ./frontend есть nginx.conf его содержимое скопировать в главный файл nginx
        в nginx.conf реализованно reverse proxy


В Docker на сервере:
    В корне репо: docker-compose up -d
    Нужны будут переменные:
        VERSION=(Любое значение)
        CI_REGISTRY_USER=(можно вытащить при помощи пайплайна)
        CI_REGISTRY_PASSWORD=(можно вытащить при помощи пайплайна)
        CI_REGISTRY_IMAGE=(можно найти в container registry)
        VUE_APP_API_URL=http://localhost:8081
    Поднимаются:
        - backend (порт 8081)
        - frontend (порт 8080)
    Зайти на Web UI можно по ссылкам:
        http://158.160.196.209:8080/catalog
        http://158.160.196.209:8080


Monitoring:
    Запуск вручную в папке ./monitor: docker-compose up -d

    - prometheus http://158.160.196.209:9090
      собирает метрики backend’а с /metrics (заказы, запросы, время ответа) и сам следит за доступностью сервиса.

    - grafana http://158.160.196.209:3000
      подключена к Prometheus как data source, используются дашборды для нагрузки (RPS, latency) и бизнес‑метрик (количество заказов, просмотры товаров).

    - alertmanager http://158.160.196.209:9093 # Alertmanager поднимаетмя и работает, но алерты не реализованы

Monitoring и Momo-store:
    - Находятся в одной сети "monitoring" 
    - Причем не важно поднимается первым Momo-store через ci/cd или Monitoring на сервере сеть будет одна и таже

Возможные ошибки:
    Иногда на stage deploy контейнер может создаться с кривым именем. 
    Его нужно удалить:
        - docker ps -a
        - docker rm имя_контейнера
    После можно запускать заново   