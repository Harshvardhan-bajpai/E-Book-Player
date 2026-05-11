# 📚 Ebook Player

A lightweight offline audiobook player built with Flutter.

This app allows users to load MP3 audiobook files directly from their phone storage and continue listening from the exact position where they stopped — similar to Spotify/Audible style resume playback.

---

# ✨ Features

* 🎧 Local MP3 audiobook playback
* 📂 Import MP3 files from device storage
* ⏯ Play / Pause controls
* ⏩ 10-second forward & rewind controls
* ⚡ Playback speed toggle
* 📍 Automatic playback position saving
* 🔄 Resume from last listened position
* 💾 Persistent audiobook library using SQLite
* 🌙 Dark UI
* 📱 Offline-first app

---

# 🛠 Tech Stack

## Frontend

* Flutter

## Audio Engine

* just_audio
* audio_service

## State Management

* Riverpod

## Database

* SQLite (sqflite)

## File Access

* file_picker

---

# 📂 Project Structure

```txt
lib/
 ├── main.dart
 │
 ├── models/
 │    └── audiobook.dart
 │
 ├── providers/
 │    └── player_provider.dart
 │
 ├── screens/
 │    ├── home_screen.dart
 │    └── player_screen.dart
 │
 ├── services/
 │    ├── audio_handler.dart
 │    ├── database_service.dart
 │    └── storage_service.dart
 │
 └── widgets/
      └── book_tile.dart
```

---

# 🚀 Getting Started

## Clone Repository

```bash
git clone <https://github.com/Harshvardhan-bajpai/E-Book-Player>
```

---

## Install Dependencies

```bash
flutter pub get
```

---

## Run App

```bash
flutter run
```

---

## Build APK

```bash
flutter build apk --release
```

APK Output:

```txt
build/app/outputs/flutter-apk/app-release.apk
```

---

# 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  just_audio:
  audio_service:
  audio_session:

  file_picker:

  sqflite:
  path:
  path_provider:

  flutter_riverpod:
```

# 👨‍💻 Author

Harshvardhan Bajpai
