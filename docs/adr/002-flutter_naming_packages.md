# ADR-002 — Presentation Layer Naming & Structure

## Status

Accepted

---

# Context

Проект разрабатывается с использованием Modular Feature-First Clean Architecture.

Так как проект новый, правила presentation слоя фиксируются заранее до появления legacy структуры.

Целью является:

* единообразная структура presentation слоя
* предсказуемый naming
* понятные navigation boundaries
* минимизация конфликтов импортов
* упрощение code review
* упрощение масштабирования feature-модулей

Для этого необходимо заранее определить:

* что является route entry
* что является крупной частью экрана
* что является reusable widget
* правила naming для presentation компонентов

---

# Decision

Внутри каждой feature используется следующая структура:

```text
presentation/
├── pages/
├── views/
├── widgets/
└── bloc/
```

---

# Folder Responsibilities

## pages/

Содержит:

* route entry points
* navigation entry widgets
* AutoRoute pages
* screen composition

Правила:

* @RoutePage обязателен
* Page является navigation boundary
* избегать сложной верстки внутри pages
* page должен orchestrate UI, а не содержать heavy UI implementation

Пример:

```dart
@RoutePage()
class CardDetailsPage extends StatelessWidget {
  const CardDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: CardDetailsView(),
    );
  }
}
```

---

## views/

Содержит:

* крупные UI sections
* основной контент экрана
* screen composition blocks
* feature-specific UI

Правила:

* views не должны содержать Scaffold
* view является крупной UI частью
* view может использовать widgets

Пример:

```dart
class CardDetailsView extends StatelessWidget {
  const CardDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        CardHeader(),
        CardBalanceWidget(),
      ],
    );
  }
}
```

---

## widgets/

Содержит:

* low-level reusable UI
* small UI components
* reusable feature widgets

Правила:

* widgets не должны зависеть от pages
* widgets не должны зависеть от views
* widgets должны быть максимально reusable

Пример:

```dart
class CardTile extends StatelessWidget {
  const CardTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
```

---

## bloc/

Содержит:

* Bloc
* Cubit
* State
* Event
* presentation state management

Правила:

* bloc не должен работать напрямую с API
* bloc работает через repository/use_case
* business orchestration не должна размещаться в bloc

---

# Naming Rules

## Classes

Обязательные suffixes:

* Page
* View

Widget suffix является optional.

Примеры:

```text
CardDetailsPage
CardDetailsView
CardTile
CardTileWidget
```

---

## Files

Использовать snake_case.

Примеры:

```text
card_details_page.dart
card_details_view.dart
card_tile.dart
```

---

# Dependency Rules

Разрешено:

```text
pages -> views
pages -> widgets
views -> widgets
```

Запрещено:

```text
widgets -> views
widgets -> pages
views -> pages
```

Допустимая цепочка:

```text
pages -> views -> widgets
```

---

# Shared/Common UI

Перенос shared/common widgets должен быть осознанным.

Правила:

* не переносить common widgets хаотично
* учитывать влияние на active branches
* учитывать release branches
* отражать переносы в MR

---

# Base Rules

## Allowed

Допускается:

* feature-specific widgets внутри widgets/
* использование Widget suffix по желанию

---

## Forbidden

Запрещено:

* heavy UI inside pages
* Scaffold inside views
* widgets depending on views/pages
* direct API usage inside bloc/cubit

---

# Goals

Данное решение фиксирует:

* единый язык внутри presentation
* predictable structure
* единообразный naming
* cleaner navigation boundaries
* уменьшение конфликтов импортов
* упрощение code review

---

# Consequences

## Positive

* presentation становится предсказуемым
* проще понимать роль компонента
* уменьшается хаос naming
* проще создавать новые feature
* cleaner imports
* меньше конфликтов при merge/rebase

---

## Negative

* требуется discipline в code review
* возможны дополнительные abstraction layers
* потребуется соблюдение naming conventions всей командой

---

# Related ADR

Связанные архитектурные решения:

* ADR-001 — Feature First Clean Architecture
* future ADR for domain/data naming
* future ADR for module dependency rules
* future ADR for navigation architecture
