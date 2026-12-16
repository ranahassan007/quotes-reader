# Quotes Reader

<p align="center">
  <img src="docs/screenshots/app_icon.png" alt="Quotes Reader app icon" width="120" />
</p>

<p align="center">
  <strong>Flutter Quotes Reader</strong> — API list, detail page, pull-to-refresh, and SQLite favourites.<br/>
  Built by <strong>RHproductions</strong> · <a href="mailto:ranahassan007@yahoo.com">ranahassan007@yahoo.com</a>
</p>

<p align="center">
  <img src="docs/screenshots/logo.png" alt="Quotes Reader logo" width="420" />
</p>

---

## Overview

**Quotes Reader** is an Android practice app made with **Flutter & Dart**. It loads quotes from a public API into a **list**, opens a **detail page**, supports **pull-to-refresh**, and saves **favourites** in local **SQLite**.

| Feature | Details |
|---|---|
| List | DummyJSON quotes feed |
| Detail | Full-screen quote page |
| Refresh | Pull-to-refresh on the list |
| Favourites | SQLite local store |
| Pages | Quotes · Favourites · Settings · How to use · Benefits · About |
| Branding | Custom app icon, logo, native splash |

---

## Screenshots

### Splash & branding

<p align="center">
  <img src="docs/screenshots/splash.png" alt="Splash screen" width="260" />
</p>

| Logo | App icon |
|:---:|:---:|
| <img src="docs/screenshots/logo.png" alt="Logo" width="260" /> | <img src="docs/screenshots/app_icon.png" alt="App icon" width="160" /> |

---

## Tech stack

Flutter / Dart · Material 3 · `http` · `sqflite` · DummyJSON

---

## Project structure

```text
lib/
  main.dart
  theme/app_theme.dart
  models/quote.dart
  database/favourites_database.dart
  services/quotes_service.dart
  services/settings_service.dart
  screens/
    quotes_list_screen.dart
    quote_detail_screen.dart
    favourites_screen.dart
    settings_screen.dart
    how_to_use_screen.dart
    benefits_screen.dart
    about_screen.dart
  widgets/
    app_drawer.dart
    brand_logo.dart
assets/branding/
docs/screenshots/
```

---

## Requirements

- Flutter SDK (stable)
- Android Studio
- Android device or emulator (USB debugging enabled for a physical phone)
- Internet connection for the first live API fetch

---

## Getting started

### 1. Open the project

```bash
cd quotes_reader
flutter pub get
```

Android Studio → **File → Open** → select the folder with `pubspec.yaml`.

### 2. Run on emulator / phone

```bash
flutter devices
flutter run
```

### 3. If `flutter run` crashes on Windows (DartWorker)

```bash
flutter clean
flutter pub get
flutter build apk --debug
adb devices
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

### 4. Java / Gradle notes (Windows)

```bash
flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
```

Configured for Gradle **9.5.0**, AGP **9.3.1**, `android.builtInKotlin=false`, `android.newDsl=false`.

See [`FIX_JAVA_GRADLE.md`](FIX_JAVA_GRADLE.md) and [`RUN_ON_OPPO.md`](RUN_ON_OPPO.md).

---

## How to use the app

1. Browse the quote list from the API.
2. Tap a quote to open the detail page.
3. Pull down to refresh the feed.
4. Tap the heart to save a favourite in SQLite.
5. Open Favourites anytime from the app bar or drawer.

---

## Developer

| | |
|---|---|
| Studio | **RHproductions** |
| Email | [ranahassan007@yahoo.com](mailto:ranahassan007@yahoo.com) |
| GitHub | [@ranahassan007](https://github.com/ranahassan007) |

---

## License

This project is provided for learning and portfolio practice.  
You may use and modify it for personal / educational work with credit to **RHproductions**.

---

<p align="center">
  Made with Flutter by <strong>RHproductions</strong>
</p>
