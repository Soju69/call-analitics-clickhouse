# Call Analytics · ClickHouse lab

Небольшой учебный проект: аналитика событий телефонии по организациям, источникам и дате. Все 122 880 строк сгенерированы через SQL; никакие звонки, персональные данные, код или показатели клиентов не использованы. Это демонстрация ClickHouse, а не описание его применения в коммерческом проекте.

## Запуск (Docker Desktop / Docker Compose v2)

Распакуй архив и открой терминал в папке проекта. В этой папке выполни:

    docker compose up -d --wait
    docker compose exec clickhouse clickhouse-client --user demo --password demo-local-only --query "SELECT count() FROM call_demo.calls"

Ожидается: 122880. Для Windows можно выполнить все команды из PowerShell. Локальный HTTP доступен только на 127.0.0.1:8123. Учётка demo / demo-local-only только для учебного окружения; наружу порт не публикуй.

Дальше открой http://localhost:8123/play, в полях доступа укажи demo и demo-local-only и запусти запросы из файлов:

- sql/03_report.sql: звонки, ошибки и p95 времени анализа по дням и источникам для одной организации.
- sql/04_explain.sql: EXPLAIN показывает, как фильтры по месяцу, организации и времени исключают части данных из чтения. Число гранул зависит от того, как хранилище объединило части.
- checks/smoke.sql: проверка набора данных и среза. Для PowerShell:

    Get-Content checks/smoke.sql -Raw | docker compose exec -T clickhouse clickhouse-client --user demo --password demo-local-only --multiquery

Для macOS/Linux:

    cat checks/smoke.sql | docker compose exec -T clickhouse clickhouse-client --user demo --password demo-local-only --multiquery

Чтобы остановить проект: docker compose down. Синтетическая база сохраняется в отдельном Docker-томе проекта. Чтобы начать заново с пустого учебного тома: docker compose down -v. Не запускай SQL-загрузку поверх уже заполненной таблицы: MergeTree не обеспечивает уникальность call_id.

## Что попробовать руками перед собеседованием (10 минут)

1. Запусти отчёт и поменяй tenant_id с 4 на 5. Посмотри, как отличаются ошибки и p95.
2. Запусти EXPLAIN и по очереди убери условие по tenant_id и диапазон времени. Сравни Parts/Granules, а не только время на маленькой выборке.
3. Проверь, чем среднее отличается от p95: добавь round(avg(analysis_latency_ms) / 1000, 1) AS avg_analysis_s в SELECT. Статус failed имеет NULL вместо времени и не должен занижать среднее.
4. Объясни проект своими словами: PostgreSQL оставил бы для транзакций и состояния, ClickHouse использовал бы для аналитики большого потока событий. ORDER BY начинается с tenant_id, потому что мой запрос всегда ищет по организации и времени. Пакеты вставок разумнее множества мелких INSERT. Для повторной доставки событий отдельно нужна идемпотентность: сортировка MergeTree не является ограничением UNIQUE.

В демо нет API, очереди, дедупликации, репликации, нагрузочного теста и реальных данных. Не используй цифры из него как коммерческие метрики.

[ClickHouse: Docker](https://clickhouse.com/docs/get-started/setup/self-managed/docker) · [MergeTree](https://clickhouse.com/docs/engines/table-engines/mergetree-family/mergetree)
