# Gallery Cleaner - Development Tasks

## Phase 1: Infrastructure & Permissions
**Goal:** App starts, handles permissions, and displays a basic UI shell.

- [x] **Infrastructure Setup**
  - [x] Add dependencies to `pubspec.yaml` (`flutter_bloc`, `get_it`, `go_router`, `photo_manager`, `isar`, `path_provider`, `logger`, `shared_preferences`).
  - [x] Create CLEAN architecture folder structure.
  - [x] Initialize `get_it` and `logger`.
  - [x] Setup `go_router` with routes for Splash, Onboarding, Home, and Trash.
- [x] **Launch Flow**
  - [x] Implement `SplashPage` to handle app launch and immediate permission requests.
  - [x] Implement `OnboardingPage` with swipe gesture instructions.
  - [x] Update `PermissionService` and `PermissionPage` for launch-time flow.
- [x] **Testing & Documentation**
  - [x] Create unit tests for `PermissionService`.
  - [x] Create widget tests for navigation.
  - [x] Update `README.md`.

## Phase 2: Gallery Loading & Display
**Goal:** User sees the first image from their phone's gallery on the home screen.

- [x] **Data & Domain Layers**
  - [x] Implement `GalleryDataSource` using `photo_manager`.
  - [x] Create `GalleryImage` entity and `IGalleryRepository` interface.
  - [x] Implement `GetGalleryImages` use case.
- [x] **Presentation Layer**
  - [x] Create `GalleryBloc` with `LoadImages` event.
  - [x] Build `ImageCard` widget to display a single gallery asset.
  - [x] Implement image pre-fetching logic (buffer of 5 images).
- [x] **Testing & Documentation**
  - [x] Unit test `GetGalleryImages` use case with mock repository.
  - [x] Widget test `ImageCard` with mock asset data.
  - [x] Update `README.md` with "Phase 2: Gallery loading and single-image display implemented."

## Phase 3: Swipe Interaction (The "Keep" Logic)
**Goal:** User can swipe right to "Keep" an image, which advances to the next image in the queue.

- [x] **Interaction Logic**
  - [x] Implement `GestureDetector` for horizontal swipes on `ImageCard`.
  - [x] Create `SwipeRight` (Keep) event in `GalleryBloc`.
  - [x] Add visual feedback (e.g., green "Keep" overlay) during right swipe.
- [x] **Testing & Documentation**
  - [x] Unit test `GalleryBloc` state transitions for `SwipeRight`.
  - [x] Widget test swipe gesture detection.
  - [x] Update `README.md` with "Phase 3: Swipe-to-keep interaction and image queue progression implemented."

## Phase 4: Soft Delete (File Relocation & Isar)
**Goal:** Swiping left moves the image file to a hidden folder and logs metadata in Isar.

- [x] **Storage & Metadata**
  - [x] Initialize Isar database and `TrashMetadata` schema.
  - [x] Implement `LocalFileDataSource` to move files between directories.
  - [x] Create `MoveToTrash` use case (Domain) and implement it (Data).
- [x] **Integration**
  - [x] Add `SwipeLeft` event to `GalleryBloc`.
  - [x] Add visual feedback (e.g., red "Delete" overlay) during left swipe.
- [x] **Testing & Documentation**
  - [x] Integration test for file relocation logic.
  - [x] Unit test `MoveToTrash` use case ensuring Isar record creation.
  - [x] Update `README.md` with "Phase 4: Soft delete (file system relocation) and metadata tracking implemented."

## Phase 5: Trash Grid View
**Goal:** User can tap a trash icon to view all soft-deleted images in a grid.

- [x] **Trash Presentation**
  - [x] Create `TrashBloc` to fetch deleted assets from Isar/Hidden folder.
  - [x] Build `TrashPage` with a 3-column grid of thumbnails.
  - [x] Add a navigation icon to the Main screen to access the Trash.
- [x] **Testing & Documentation**
  - [x] Widget test `TrashPage` for grid rendering.
  - [x] Unit test `TrashBloc` data loading.
  - [x] Update `README.md` with "Phase 5: Trash view with grid display of deleted images implemented."

## Phase 6: Restore & Permanent Delete
**Goal:** User can restore images to the gallery or delete them forever from the Trash view.

- [x] **Trash Management**
  - [x] Implement `RestoreFromTrash` and `PermanentlyDelete` use cases.
  - [x] Add bulk action buttons ("Empty Trash", "Restore All") to `TrashPage`.
  - [x] Implement multi-select logic in `TrashBloc`.
- [x] **Testing & Documentation**
  - [x] Unit test restoration logic (verify file moves back to original path).
  - [x] Unit test permanent deletion (verify file is removed from storage).
  - [x] Update `README.md` with "Phase 6: Restoration and permanent deletion (including bulk actions) implemented."

## Phase 7: 30-Day Auto-Cleanup & Polish
**Goal:** App automatically removes expired trash on startup; finalize logging and UI.

- [x] **Automation & Cleanup**
  - [x] Implement `CleanupExpiredTrash` use case.
  - [x] Trigger cleanup logic on app startup.
  - [x] Add final observability logs for all major user actions.
- [x] **Final Polish**
  - [x] Add "Empty State" UI for Gallery and Trash.
  - [x] Ensure `.nomedia` file creation for Android hidden folder.
- [x] **Testing & Documentation**
  - [x] Unit test date logic for 30-day expiry.
  - [x] Final manual verification on Android and iOS.
  - [x] Update `README.md` with final feature set and usage instructions.
