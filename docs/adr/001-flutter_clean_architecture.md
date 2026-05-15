# ADR-001 — Feature First Clean Architecture

## Status

Accepted

# Context

Проект разрабатывается на Flutter с использованием Feature-First подхода и Clean Architecture.

Основные цели архитектуры:

* единообразная структура модулей
* разделение ответственности между слоями
* масштабируемость
* предсказуемость структуры
* упрощение поддержки и рефакторинга
* минимизация связанности между слоями

Проект является новым, поэтому архитектурные правила фиксируются до появления legacy кода.

---

# Decision

Каждая feature должна иметь следующую структуру:

```text
feature/
├── presentation/
├── domain/
└── data/
```

Полная структура feature:

```text
feature/
├── presentation/
│   ├── bloc/
│   ├── cubit/
│   ├── pages/
│   ├── widgets/
│   └── state/
│
├── domain/
│   ├── models/
│   ├── repositories/
│   └── use_cases/
│
└── data/
    ├── models/
    ├── repositories/
    ├── services/
    └── mappers/
```

---

# Presentation Layer

Содержит:

* UI
* Bloc/Cubit
* widgets
* pages
* presentation state
* обработку пользовательских событий

Presentation не должен:

* знать о data implementation
* работать напрямую с API
* содержать бизнес orchestration

---

# Domain Layer

## domain/models

Содержит:

* бизнес модели
* сущности предметной области

Правила:

* domain модели не должны зависеть от data
* не использовать DTO API
* не использовать инфраструктурные зависимости
* избегать fromJson/toJson

Пример:

```dart
@freezed
class User with _$User {
  const factory User({
    int? id,
    String? firstname,
  }) = _User;
}
```

---

## domain/repositories

Содержит контракты.

Пример:

```dart
abstract interface class UserRepository {
  Future<User> getUser();
}
```

Правила:

* только контракты
* не использовать data/models
* возвращать domain модели

---

## domain/use_cases

Use case является опциональным.

Используется когда:

* есть сложная бизнес логика
* требуется orchestration
* нужно объединить несколько источников данных
* логика не должна лежать в Bloc

Не использовать для простого CRUD.

Пример:

```dart
class GetProfileUseCase {
  final UserRepository repository;

  GetProfileUseCase(this.repository);

  Future<User> call() {
    return repository.getUser();
  }
}
```

---

# Data Layer

## data/models

Содержит:

* DTO
* API response/request
* storage модели

Пример:

```dart
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(name: 'id') int? id,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
```

---

## data/services

Содержит:

* API clients
* local storage
* websocket
* firebase
* infrastructure layer

Services не должны содержать бизнес логику.

---

## data/repositories

Реализация domain контрактов.

Ответственность:

* работа с services
* orchestration data sources
* mapping
* скрытие инфраструктуры

Пример:

```dart
class UserRepositoryImpl implements UserRepository {
  final AuthService service;

  UserRepositoryImpl(this.service);

  @override
  Future<User> getUser() async {
    final response = await service.getUser();

    return response.toEntity();
  }
}
```

---

## data/mappers

Mapper является опциональным.

Используется когда:

* DTO != domain model
* требуется separation between API and domain

Пример:

```dart
extension UserModelMapper on UserModel {
  User toEntity() {
    return User(
      id: id,
      firstname: firstname,
    );
  }
}
```

---

# Base Rules

## Allowed

Допускается:

* отсутствие use_cases в простых feature
* отсутствие mapper если model == entity
* упрощенная структура для простых сценариев

---

## Forbidden

Запрещено:

* зависимость domain от data
* использование DTO в presentation
* бизнес логика в services
* прямой вызов API из Bloc/Cubit

---

# Simplified Structure

Для простых feature допустима структура:

```text
feature/
├── domain/
│   ├── models/
│   └── repositories/
│
└── data/
    ├── models/
    ├── repositories/
    └── services/
```

Без:

* use_cases
* mappers

---

# Naming Rules

Использовать:

* snake_case для файлов
* PascalCase для классов

Примеры:

```text
user_model.dart
auth_repository.dart
get_profile_use_case.dart
```

DTO должны иметь суффикс Model:

```text
UserModel
DeviceModel
AccountModel
```

Domain модели:

```text
User
Device
Account
```

---

# Consequences

Плюсы:

* единообразная структура
* предсказуемость
* упрощение поддержки
* cleaner architecture
* масштабируемость

Минусы:

* больше boilerplate
* дополнительные abstraction layers
* возможное дублирование моделей

---

# Future Decisions

Отдельными ADR будут зафиксированы:

* DI architecture
* Navigation architecture
* State management
* Design system
* Networking layer
* Error handling
* Offline/cache strategy
