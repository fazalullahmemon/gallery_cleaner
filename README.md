# Gallery Cleaner

An app designed to help users quickly clean up their phone gallery using simple swipe gestures.

## Features
- **Splash Screen**: Professional launch screen that handles initial app setup and permission requests.
- **Onboarding Flow**: Guided instructions for new users on how to use the swipe gestures and trash system.
- **Swipe Interaction**: Swipe right to keep an image, swipe left to soft delete.
- **Soft Delete**: Images moved to a hidden folder, removed from system gallery but kept for 30 days.
- **Trash Management**: View deleted images in a grid, restore them, or delete them permanently.
- **Auto-Cleanup**: Automatically removes images from trash that are older than 30 days upon app startup.
- **Privacy**: All operations are local; no images or metadata leave the device.

## Architecture
Strict adherence to **CLEAN Architecture** and **BloC State Management**.
- **Data Layer**: Repositories, Data Sources (PhotoManager, Isar, File System).
- **Domain Layer**: Entities, Repository Interfaces, Use Cases.
- **Presentation Layer**: BloCs, Pages, Widgets.
- **Dependency Injection**: Managed via `get_it`.

## Completed Phases

### Phase 1: Infrastructure & Permissions
Project setup and permission handling completed.
- CLEAN architecture folder established.
- `PermissionService` implemented for gallery access.
- Basic navigation with `go_router`.
- **Splash Screen** added to handle launch-time permissions.
- **Onboarding Flow** added to guide new users.

### Phase 2: Gallery Loading & Display
Gallery loading and single-image display implemented.
- `GalleryDataSource` using `photo_manager`.
- `ImageCard` widget for high-quality thumbnails.

### Phase 3: Swipe Interaction (The "Keep" Logic)
Swipe-to-keep interaction and image queue progression implemented.
- `Dismissible` cards with visual feedback.
- Image buffer management in `GalleryBloc`.

### Phase 4: Soft Delete (File Relocation & Isar)
Soft delete (file system relocation) and metadata tracking implemented.
- Isar database integration for trash metadata.
- `LocalFileDataSource` for file system moves.

### Phase 5: Trash Grid View
Trash view with grid display of deleted images implemented.
- `TrashBloc` for state management.
- 3-column grid view of deleted thumbnails.

### Phase 6: Restore & Permanent Delete
Restoration and permanent deletion (including bulk actions) implemented.
- Multi-selection support in Trash.
- Bulk "Empty Trash" and "Restore All" features.

### Phase 7: 30-Day Auto-Cleanup & Polish
- `CleanupExpiredTrash` logic triggered on startup.
- Observability with centralized logging.
- Unit and widget tests for all layers (+14 passing tests).

## Getting Started
1. Ensure you have the Flutter SDK installed.
2. Run `flutter pub get`.
3. Run `flutter pub run build_runner build` to generate Isar code.
4. Run `flutter run`.
