# Gallery Cleaner - Technical Design Document

## 1. Architectural Overview (CLEAN Architecture)
Following the project mandates, the app is divided into three layers to ensure testability and separation of concerns.

### Data Layer
- **Repositories:** Implementations of Domain repository interfaces.
- **Data Sources:**
  - `GalleryDataSource`: Wraps `photo_manager` for device gallery access.
  - `LocalFileDataSource`: Handles file system operations (moving/deleting files) via `path_provider`.
  - `TrashMetadataDataSource`: A local database (Isar or SQLite) to track when files were moved to trash (for the 30-day auto-delete logic).
- **Models:** DTOs for gallery assets and trash metadata.

### Domain Layer
- **Entities:** `GalleryImage`, `TrashImage`.
- **Repositories (Interfaces):** `IGalleryRepository`, `ITrashRepository`.
- **Use Cases:**
  - `GetGalleryImages`: Fetches images not in trash.
  - `MoveToTrash`: Handles file relocation and metadata logging.
  - `RestoreFromTrash`: Moves file back to original/gallery location.
  - `PermanentlyDelete`: Deletes file from storage.
  - `CleanupExpiredTrash`: Logic to delete files older than 30 days.

### Presentation Layer
- **State Management:** BloC (`flutter_bloc`).
  - `GalleryBloc`: Manages the swipeable image queue.
  - `TrashBloc`: Manages the grid view, bulk actions, and restoration.
- **Navigation:** `go_router` for deep linking and declarative routing.
- **Dependency Injection:** `get_it` for singleton and factory registrations.

## 2. Technical Implementation Details

### Soft Delete & Hidden Folder
- **Mechanism:** When "Soft Deleted", the file is moved from the public gallery directory to the App's private directory (e.g., `applicationDocumentsDirectory/.trash/`). 
- **Android:** A `.nomedia` file will be created in the `.trash/` folder to ensure system galleries ignore these files.
- **iOS:** Files moved to the app's sandbox are automatically hidden from the system Photos app.
- **Metadata:** The local database will store the `original_path`, `trash_path`, and `deleted_at` timestamp.

### 30-Day Retention Logic
- **Logic:** On app startup, the `CleanupExpiredTrash` use case will run, identifying and permanently deleting files where `now - deleted_at > 30 days`.

### Performance & Caching
- **Package:** `photo_manager` for efficient thumbnail loading directly from native APIs.
- **Strategy:** The `GalleryBloc` will maintain a buffer of 5 images. As the user swipes, the buffer is refilled in the background.

### Observability
- **Package:** `logger` for structured console output.
- **Implementation:** A global `Logger` instance injected via `get_it`. Every repository and use case will log key events (file moves, errors, permission denials).

## 3. UI/UX Design
- **Main Screen:** Full-screen card-based UI with `GestureDetector` for swipes. Overlay indicators for "Keep" (Right) and "Delete" (Left).
- **Trash Screen:** 3-column grid view of thumbnails. 
  - **Bulk Actions:** "Empty Trash" (Deletes all) and "Restore All" (Moves all back).
  - **Selection Mode:** Long-press to select multiple specific images.

## 4. Testing Strategy
- **Unit Tests:** Mock data sources to test Use Cases and BloC logic (e.g., ensuring 30-day logic correctly identifies expired files).
- **Widget Tests:** Test swipe interactions and grid rendering using `flutter_test`.
- **Integration Tests:** Verify actual file system moves on emulators/simulators.
