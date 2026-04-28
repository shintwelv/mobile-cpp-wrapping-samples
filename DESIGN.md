# Image Processor Mobile App Design

This document outlines the UI/UX design and technical requirements for the mobile samples integrating the C++ `ImageProcessor` library. The goal is to demonstrate cross-platform C++ wrapping by providing a consistent set of image manipulation tools.

## 1. Functional Requirements

The application must support the following features provided by the C++ core:
- **Image Picking**: Select an image from the device gallery or camera.
- **Preview**: View the current state of the image after processing.
- **Resize**: Scale the image to user-defined width and height.
- **Rotate**: Rotate the image by 90, 180, or 270 degrees.
- **Grayscale**: Convert the color image to a single-channel grayscale image.
- **Export**: Save the processed image to the device storage in PNG, JPEG, or BMP formats.

## 2. UI/UX Design

### 2.1 Main Screen
A single-page interface focusing on the image preview and a bottom toolbar for actions.

- **Header**: App title and a "Reset" button to revert to the original image.
- **Image View (Center)**: 
  - Displays the current processed image.
  - Maintains aspect ratio.
  - Shows "No Image Selected" placeholder initially.
- **Action Toolbar (Bottom)**:
  - **Pick Image**: Floating Action Button (FAB) or Primary button to open the native gallery.
  - **Rotate**: Button that cycles through 90° -> 180° -> 270° -> 0°.
  - **Grayscale**: Toggle or button to apply the grayscale filter.
  - **Resize**: Button that opens a modal/bottom-sheet.
  - **Save**: Button that opens a format selection menu.

### 2.2 Modals & Dialogs
- **Resize Dialog**:
  - Input fields for `Width` and `Height`.
  - "Maintain Aspect Ratio" checkbox (logic handled on the UI side before calling C++).
  - "Apply" and "Cancel" buttons.
- **Save Menu**:
  - Options: `Save as PNG`, `Save as JPEG`, `Save as BMP`.
  - Success/Failure Toast notifications.

## 3. Technical Integration Strategy

### 3.1 Data Flow
1. **Native Side**: Pick image -> Decode to raw RGBA buffer (or relevant format).
2. **Bridge**: Pass pointer/buffer + metadata (W, H, Channels) to C++.
3. **C++ Side**: Execute requested operation -> Return new `ImageData` struct.
4. **Native Side**: Convert raw buffer back to platform-specific image (Bitmap/UIImage/ui.Image) -> Update UI.
5. **Memory**: Explicitly call `free_image_data` in C++ via the bridge to prevent leaks.

### 3.2 Platform-Specific Bridges
- **Android**: JNI (Java Native Interface) with C++ Support.
- **iOS**: Swift with C-compatible bridging (From Swift 5.9).
- **Flutter**: Dart FFI (Foreign Function Interface).
- **React Native**: JSI (JavaScript Interface) or Turbo Modules for high-performance buffer handling.

## 4. Visual Style
- **Theme**: Clean, minimalist "Modern Lab" look.
- **Primary Color**: #2196F3 (Material Blue).
- **Secondary Color**: #FF4081 (Pink).
- **Transitions**: Smooth fade-in when the image updates after a C++ operation.
