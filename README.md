# Feastly – Flutter frontend

A responsive food-delivery app frontend built with Flutter and Dart.

## Run locally
1. Install Flutter SDK and Android Studio (Android SDK/emulator).
2. Extract this folder.
3. From this folder run:
   ```bash
   flutter pub get
   flutter run
   ```
4. For a browser preview: `flutter run -d chrome`

## Included
- Home screen with location, search, categories and food cards
- Search screen with live text filtering
- Product detail bottom sheet
- Cart with quantity controls and price summary
- Profile screen and login/signup dialog UI
- Responsive layout using LayoutBuilder

## Notes
This is a frontend prototype. Authentication, live inventory, delivery tracking,
maps, backend APIs and real payments are not connected. Food photos load from
Unsplash and therefore require an internet connection.
