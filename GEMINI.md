# Gallery Cleaner Project Rules

## Project Overview
A Flutter application designed for efficient gallery cleanup using swipe gestures (left to soft delete, right to keep). Features a trash view for permanent deletion or restoration.

## Coding Standards
- **Dart & Flutter:** Follow the official [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines.
- **Widget Structure:** Prefer `const` constructors where possible. Break down complex widgets into smaller, reusable components.
- **State Management:** Use **BloC** (`flutter_bloc` package) for all state management. Avoid `setState` for anything beyond simple, localized UI state.
- **Naming Conventions:**
  - Classes: `UpperCamelCase`
  - Variables/Functions: `lowerCamelCase`
  - Files: `snake_case.dart`

## Architecture & Structure
- **CLEAN Architecture:** The project must strictly adhere to CLEAN Architecture principles:
  - **Data Layer:** Repositories implementations, Data Sources (local/remote), and Models (DTOs).
  - **Domain Layer:** Entities, Repository interfaces, and Use Cases. This layer must have NO dependencies on other layers.
  - **Presentation Layer:** BloCs, Pages, and Widgets.
- **Dependency Injection:** Use `get_it` or a similar service locator for dependency injection across layers.
- **UI:** Keep widgets focused on presentation. All business logic must reside in Use Cases and BloCs.

## Engineering Principles
- **Observability & Testability:** Build in logging, metrics, and tracing from the start. Ensure all components are designed to be easily unit and integration tested.
- **KISS (Keep It Simple, Sir):** Keep solutions as simple as possible. Avoid unnecessary abstractions that don't add immediate value.
- **YAGNI (You're Not Gonna Need It):** Avoid speculative complexity or over-engineering. Do not implement features or infrastructure until they are actually needed.

## Testing Requirements
- **Widget Tests:** Every new UI component must have a corresponding widget test in `test/`.
- **Unit Tests:** Business logic and services must be covered by unit tests.
- **Validation:** Always verify that gallery permissions are handled gracefully.

## Project Specific Mandates
- **Swipe Logic:** Swipe left must move images to a "soft delete" (internal trash) state. Swipe right keeps the image.
- **Gallery Access:** Use industry-standard packages for gallery access (e.g., `photo_manager` or `wechat_assets_picker`).
- **Privacy:** Never log or export user images or metadata to external servers. All operations must be local to the device.
