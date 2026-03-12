# Gallery Cleaner App Requirements

## Overview
An app designed to help users quickly clean up their phone gallery by showing images one by one and allowing them to decide whether to keep or delete each one using simple swipe gestures.

## Core Features
1. **Image Display**: Show images from the phone's gallery one by one in a full-screen or card-based interface.
2. **Swipe Left (Soft Delete)**: Swiping an image to the left will "soft delete" it, moving it to a hidden trash folder within the app.
3. **Swipe Right (Keep)**: Swiping an image to the right will keep the image and move to the next one.
4. **Gallery Access**: The app needs permission to access and manage the device's gallery/photos.
5. **Trash View**:
    - Accessible via a trash icon on the main screen.
    - Displays all soft-deleted images.
    - **Restore**: Allows users to move an image back to the main gallery.
    - **Delete Forever**: Permanently removes the image from the device.

## User Flow
- Upon opening, the app requests necessary permissions.
- The app loads images from the gallery.
- The user is presented with the first image.
- User swipes right to keep, left to soft delete.
- The next image is shown automatically (no confirmation or summary).
- User can tap the trash icon at any time to manage soft-deleted images.
