# SnapNote

SnapNote is a Flutter mobile application that lets users capture a screenshot, extract text using OCR, and save the result as a note for later reference.

## Overview

This project turns screenshots into editable notes by combining image capture, OCR text recognition, and local storage. It is designed to be simple, fast, and useful for saving information from images, documents, or screen content.

## Features

- Capture or select an image from the device gallery
- Extract text from the image using Google ML Kit OCR
- Preview the recognized text before saving
- Save notes locally with Hive
- View, edit, and delete saved notes
- Clean Material design interface

## Tech Stack

- Flutter
- Dart
- Google ML Kit Text Recognition
- Image Picker
- Hive for local storage
- Intl for date formatting

## Project Structure

- lib/main.dart - Application entry point
- lib/features/home - Home screen and note list
- lib/features/extractor - OCR extraction workflow
- lib/features/note_view - Note viewing and editing screen
- lib/core/services - OCR and storage services
- lib/core/models - Data models such as notes
- lib/core/theme - App theme and styling

## Prerequisites

Make sure you have the following installed:

- Flutter SDK (version 3.8.1 or newer)
- Dart SDK
- Android Studio or VS Code with Flutter extensions
- An emulator or a physical device

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/Colabidol/SnapNote.git
   cd SnapNote
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Generate Hive code if needed:
   ```bash
   dart run build_runner build
   ```

## Running the App

To run the app on an emulator or connected device:

```bash
flutter run
```

## Building for Production

### Android

```bash
flutter build apk
```

### iOS

```bash
flutter build ios
```

## Testing

Run the test suite with:

```bash
flutter test
```

## Usage

1. Open the app on your device.
2. Tap the add or capture option to select an image.
3. Wait for text extraction to finish.
4. Review the extracted text and save it as a note.
5. Open saved notes from the main screen to edit or delete them.

## Notes

- Notes are stored locally on the device using Hive.
- OCR accuracy depends on the quality of the image and the text displayed.

## Contributing

Contributions are welcome. If you would like to improve the app, please open an issue or submit a pull request.

## License

This project does not currently include a license file. If you plan to reuse or distribute it, consider adding an appropriate open-source license.
