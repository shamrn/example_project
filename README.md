## Архитектура

В проекте используется Clean Architecture.

## State manager

Используется `Bloc / Cubit`.

## Паттерны

Presentation:

- Debounce.
- Side effects.
- State manager.
- Take latest.

Data:

- Repository.
- DTO / Mapper.

Общие:

- Singleton / Lazy Singleton.
- Dependency Injection.
- Functional error handling через `Result`.
- Retry.

## Дополнительно

- Подключены линтеры и скрипт для автоматизации проверки кода.
- Все тексты вынесены в локализацию.
- UI сделан как для реального продукта: loading, empty, error, retry, content states, sentry (external logger).
- Display mode для 120 FPS, если устройство поддерживает.
- Написаны тесты для repository, use case и cubit.
