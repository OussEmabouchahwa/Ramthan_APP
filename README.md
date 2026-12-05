<div align="center">

<img src="assets/logo/app_icon.png" width="110" alt="Sakina logo" />

# سكينة · Sakina

**صلاتك، أذكارك، وقصصك… في مكان واحد**
*Your prayers, your athkar and your stories — in one calm place.*

![Flutter](https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.13-0175C2?logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%7C%20Firestore-FFCA28?logo=firebase&logoColor=black)
![Platforms](https://img.shields.io/badge/platforms-Android%20%7C%20iOS%20%7C%20Web-10163F)
![RTL](https://img.shields.io/badge/UI-Arabic%20RTL-D6AE55)
![Tests](https://img.shields.io/badge/tests-15%20passing-2E7D32)

</div>

---

## Table of contents

- [Overview](#overview)
- [Features](#features)
- [Screenshots](#screenshots)
- [Architecture](#architecture)
- [Project structure](#project-structure)
- [Design system](#design-system)
- [Data sources (APIs)](#data-sources-apis)
- [Getting started](#getting-started)
- [Firebase setup](#firebase-setup)
- [GPS, compass and adhan](#gps-compass-and-adhan)
- [Testing](#testing)
- [How to change things](#how-to-change-things)
- [Code conventions](#code-conventions)
- [Roadmap](#roadmap)
- [Credits](#credits)

---

## Overview

**Sakina (سكينة)** is a Muslim daily companion app built with **Flutter**, fully **right-to-left**
with Arabic typography. Its look, called **“Kairouan”**, is night indigo with gold as the only
accent, Material 3 components and **liquid-glass** cards floating over a soft moon and mosque.

It gathers what a Muslim needs every day:

- accurate **prayer times** for the user's real location, with **adhan notifications**;
- the **qibla** direction with a live compass;
- the full **Quran** (Uthmani script) and **10 hadith books**;
- **athkar** from *Hisn al-Muslim* with a tasbih counter;
- **stories of the prophets**, read chapter by chapter, backed by a free cloud database;
- an account (or guest mode) that **syncs progress** across devices.

Everything loaded from the internet is cached on the device, so the app keeps working **offline**.

## Features

| | Feature | Details |
|---|---|---|
| 🕌 | **Prayer times** | Aladhan API, Muslim World League method, Hijri date, day switcher, live countdown to the next prayer |
| 🔔 | **Adhan notifications** | Scheduled 7 days ahead, per-prayer bells, main switch, rescheduled when the city changes |
| 📍 | **GPS location** | Real position → city name (reverse geocoding); prayer times and qibla follow it |
| 🧭 | **Qibla** | Bearing + distance to the Kaaba, dial that turns with the phone compass, “facing the qibla” hint |
| 📖 | **Quran** | 114 surahs, mushaf-style reader with ﴿١﴾ verse markers, adjustable text size, “continue reading” |
| 📚 | **Hadith** | Bukhari, Muslim, Abu Dawud, Tirmidhi, Nasa'i, Ibn Majah, Malik, Nawawi 40, Qudsi, Dehlawi — chapter by chapter |
| 📿 | **Athkar** | 8 categories (morning, evening, after prayer…), filters, tasbih counter, ✓ when done today |
| 🌙 | **Prophets stories** | Chapters with Quran verses, progress saved, stored in Firestore with an offline copy |
| 👤 | **Account** | Email/password, password reset, guest mode, progress sync (streak, weekly athkar, last surah…) |
| 🎨 | **Design** | “Kairouan” indigo & gold, liquid-glass cards and tab bar, System / Light / Dark choice in the profile, one design system for colors, fonts and sizes |
| 📶 | **Offline** | Every API answer cached on the device; static content (Quran, hadith, athkar) never re-downloaded |

## Screenshots

| Login | Home | Prayer times | Qibla |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/01_login.png" width="200"/> | <img src="docs/screenshots/02_home.png" width="200"/> | <img src="docs/screenshots/03_prayer_times.png" width="200"/> | <img src="docs/screenshots/04_qibla.png" width="200"/> |

| Athkar | Tasbih counter | Prophets stories | Story reader |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/05_athkar.png" width="200"/> | <img src="docs/screenshots/06_athkar_counter.png" width="200"/> | <img src="docs/screenshots/07_stories.png" width="200"/> | <img src="docs/screenshots/08_story_reader.png" width="200"/> |

| Quran | Surah reader | Hadith books | Hadith chapter |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/10_quran.png" width="200"/> | <img src="docs/screenshots/11_surah.png" width="200"/> | <img src="docs/screenshots/12_hadith_books.png" width="200"/> | <img src="docs/screenshots/13_hadith_chapter.png" width="200"/> |

| Profile | Light mode |
|:---:|:---:|
| <img src="docs/screenshots/09_profile.png" width="200"/> | <img src="docs/screenshots/14_home_light.png" width="200"/> |

> Screenshots taken on an Android emulator (720×1280) in the dark theme, except the last one.

## Architecture

The app follows a simple **feature-first, layered architecture** — easy to read for an
intermediate developer, without heavy frameworks:

```mermaid
flowchart TD
    subgraph UI["UI layer (features/*)"]
        S[Screens<br/>short, only arrange widgets]
        W[Feature widgets]
        CW[Core widgets<br/>AppCard, AppButton, AsyncView…]
    end

    subgraph State["State"]
        VN[ValueNotifiers<br/>theme · progress · location · adhan settings]
    end

    subgraph Data["Data layer (features/*/data)"]
        R[Repositories<br/>Prayer · Qibla · Quran · Hadith · Athkar · Stories]
        AU[AuthRepository]
        PR[ProgressRepository]
        LR[LocationRepository]
        AN[AdhanNotifications]
    end

    subgraph Infra["Infrastructure (core/*)"]
        AC[ApiClient<br/>the ONLY http code + offline cache]
        FB[FirebaseSetup]
        SP[(SharedPreferences)]
    end

    EXT1[(Free REST APIs)]
    EXT2[(Firebase Auth + Firestore)]
    GPS[[GPS · Compass · Local notifications]]

    S --> W --> CW
    S -- "AsyncView(load: repo.fetch…)" --> R
    S -- listens --> VN
    R --> AC --> EXT1
    AC --> SP
    AU --> EXT2
    PR --> SP
    PR --> EXT2
    R -. stories .-> EXT2
    LR --> GPS
    AN --> GPS
    VN --- PR & LR & AN
```

**Key ideas**

1. **Screens never fetch data themselves.** They call a repository (created once in
   [`lib/app/services.dart`](lib/app/services.dart)) and display it with `AsyncView`
   (spinner → data, or an error with a retry button).
2. **One network entry point.** [`ApiClient`](lib/core/network/api_client.dart) does every HTTP call,
   saves each answer locally and falls back to it when offline.
3. **Reactive state with `ValueNotifier`.** Theme, user progress, location and adhan settings are
   notifiers; widgets rebuild with `ValueListenableBuilder`. No extra state-management package.
4. **Firebase is optional at runtime.** If it is not configured, the app runs in guest mode and
   keeps progress on the device only.

**Data flow example — next prayer card**

```mermaid
sequenceDiagram
    participant UI as NextPrayerCard
    participant PR as PrayerRepository
    participant LR as LocationRepository
    participant AC as ApiClient
    participant API as Aladhan API
    UI->>PR: fetchNextPrayer(now)
    PR->>LR: current city (lat, lng)
    PR->>AC: getJson(/timings/dd-mm-yyyy?lat&lng&method=3)
    AC->>API: GET
    API-->>AC: JSON (or offline → cached copy)
    AC-->>PR: data
    PR-->>UI: Prayer(name, time)
    UI->>UI: 1-second timer → countdown
```

## Project structure

```
lib/
├─ main.dart                    → init Firebase, theme, progress, location, notifications
├─ firebase_options.dart        → generated by `flutterfire configure` (placeholder until then)
├─ app/
│  ├─ app.dart                  → MaterialApp, themes, RTL
│  ├─ routes.dart               → every route name + arguments
│  ├─ services.dart             → ★ every repository created once
│  └─ theme_controller.dart     → system / light / dark (saved)
├─ core/                        → shared by many features
│  ├─ constants/                → app_strings.dart (all UI text), app_config.dart (API urls, method)
│  ├─ firebase/                 → firebase_setup.dart
│  ├─ location/                 → AppLocation, LocationRepository (GPS + city name)
│  ├─ network/                  → ApiClient (+ offline cache)
│  ├─ theme/                    → ★ design system: colors, text styles, sizes, icons, ThemeData
│  ├─ utils/                    → screen_size.dart, formatters, messages, text_scale
│  └─ widgets/                  → AppPage, GlassPanel, ListGroup, PrayerTimetable, DhikrCounter, QiblaDial, StatPanel, AsyncView, …
└─ features/                    → one folder per part of the app
   ├─ auth/      login, sign up, guest
   ├─ home/      next prayer, shortcuts, hadith of the day
   ├─ prayer/    prayer times + adhan notifications
   ├─ qibla/     compass + bearing + distance
   ├─ athkar/    categories + tasbih session
   ├─ quran/     surahs + reader
   ├─ hadith/    books + chapters
   ├─ stories/   prophets stories (Firestore)
   ├─ profile/   account, stats, settings, progress sync
   └─ shell/     bottom tab bar
       each feature:
         xxx_screen.dart   → the page (short)
         widgets/          → pieces used only by this feature
         data/             → models + xxx_repository.dart

assets/
├─ icons/        SVGs drawn for Sakina (tasbih, prayer, mosque art); other icons are Material
├─ fonts/        Readex Pro, Amiri, Reem Kufi (bundled, work offline)
├─ logo/         app icon (gold rosette on indigo) + logo mark
└─ data/         stories.json (offline copy + Firestore seed)

tool/
├─ make_logo.py          → regenerates the logo
└─ seed_firestore/       → uploads the stories to Firestore
test/                    → unit + widget tests
```

## Design system

All visual decisions live in **one place**: [`lib/core/theme/`](lib/core/theme).

| Token | File | Example |
|---|---|---|
| Colors (light + dark) | `app_colors.dart` | `context.colors.ground` → `#10163F` (indigo), `gold` → `#D6AE55` |
| Typography | `app_text_styles.dart` | Readex Pro (UI), Amiri (sacred text), Reem Kufi (brand) |
| Spacing / radius / heights | `app_sizes.dart` | `AppSpace.lg`, `AppRadius.group`, `AppHeights.timetableRow` |
| Glass surface | `widgets/glass_panel.dart` | `GlassPanel(child: …)` — blur, see-through tint, bright edge |
| Icons | `app_icons.dart` | `AppIcons.compass` |
| Screen size | `utils/screen_size.dart` | `context.screen.scale(300)`, `isTablet`, `pagePadding` |

Pages never contain raw colors or font sizes — change a token and the whole app follows.

## Data sources (APIs)

All free, no API key.

| Data | Source | Repository |
|---|---|---|
| Prayer times + Hijri date | [Aladhan](https://aladhan.com/prayer-times-api) `/timings` | `PrayerRepository` |
| Qibla bearing | Aladhan `/qibla` (distance computed with haversine) | `QiblaRepository` |
| Quran (Uthmani) | [alquran.cloud](https://alquran.cloud/api) | `QuranRepository` |
| Hadith (Arabic) | [fawazahmed0/hadith-api](https://github.com/fawazahmed0/hadith-api) | `HadithRepository` |
| Athkar (Hisn al-Muslim) | [nawafalqari/azkar-api](https://github.com/nawafalqari/azkar-api) | `AthkarRepository` |
| City name from GPS | [BigDataCloud](https://www.bigdatacloud.com) reverse geocoding | `LocationRepository` |
| Prophets stories | Firebase **Firestore** (free Spark plan) + `assets/data/stories.json` | `StoriesRepository` |

## Getting started

**Requirements:** Flutter 3.47+ (Dart 3.13+), Android SDK 37 for Android builds, Xcode for iOS.

```bash
git clone https://github.com/OussEmabouchahwa/Ramthan_APP.git
cd Ramthan_APP
flutter pub get
flutter run            # pick a device / emulator
```

Other builds:

```bash
flutter build apk      # Android
flutter build ios      # iOS (macOS only)
flutter build web      # Web
```

The app runs immediately in **guest mode** — Firebase is only needed for accounts and cloud sync.

## Firebase setup

1. Create a project on the [Firebase console](https://console.firebase.google.com).
2. **Authentication → Sign-in method** → enable *Email/Password* and *Anonymous*.
3. **Firestore Database** → create it, then publish the rules from [`firestore.rules`](firestore.rules):
   - `users/{uid}` → only the owner can read/write;
   - `stories/*` → readable by everyone, not writable from the app.
4. Connect the app:
   ```bash
   npm install -g firebase-tools
   firebase login
   dart pub global activate flutterfire_cli
   flutterfire configure      # replaces lib/firebase_options.dart
   ```
5. Upload the prophets stories:
   - Firebase console → Project settings → Service accounts → **Generate new private key** →
     save as `tool/seed_firestore/service-account.json` (**secret – already git-ignored**).
   - ```bash
     cd tool/seed_firestore
     npm install
     npm run seed
     ```

Firestore document of a user:

```json
users/{uid} = {
  "name": "...", "email": "...", "createdAt": <timestamp>,
  "progress": {
    "athkarDone": { "أذكار الصباح": "2026-12-01" },
    "athkarPerDay": { "2026-12-01": 26 },
    "lastSurah": 2,
    "storyChapters": { "yusuf": 2 },
    "finishedStories": ["idris"],
    "lastStory": "yusuf",
    "lastSync": "2026-12-01T21:40:00"
  }
}
```

## GPS, compass and adhan

- **Location** — asked on first start; the city name is found from the coordinates and saved.
  Update it from *Profile → المدينة* or *Qibla → استعمل موقعي*. Default city: Sfax (`app_config.dart`).
- **Compass** — the qibla dial rotates with the phone's magnetometer and shows
  *“أنت الآن باتجاه القبلة”* within 5°.
- **Adhan** — `flutter_local_notifications` schedules exact alarms for the next 7 days
  (35 notifications, under the iOS limit of 64). Rescheduled at startup and whenever the city,
  the main switch or a prayer bell changes. Android permissions: location, `POST_NOTIFICATIONS`,
  `SCHEDULE_EXACT_ALARM`, `RECEIVE_BOOT_COMPLETED`.

## Testing

```bash
flutter analyze   # static analysis — no issues
flutter test      # 15 tests
```

Covered: formatters, next-prayer logic, qibla distance, progress (streak, weekly count, JSON),
adhan settings, stories JSON validity, and a widget test of the story reader (chapters + saved progress).

## How to change things

| I want to change… | Edit |
|---|---|
| a color | `lib/core/theme/app_colors.dart` |
| a font / text size | `lib/core/theme/app_text_styles.dart` |
| spacing / radius | `lib/core/theme/app_sizes.dart` |
| a word in the UI | `lib/core/constants/app_strings.dart` |
| default city / prayer method / an API URL | `lib/core/constants/app_config.dart` |
| a prophet story | `assets/data/stories.json`, then `npm run seed` |
| the logo | `tool/make_logo.py`, then `dart run flutter_launcher_icons` |

## Code conventions

1. **No hard-coded colors or font sizes** in pages — use `context.colors.x` and `AppTextStyles.x`.
2. **Written once, used everywhere** — a widget or function needed by 2+ features lives in `core/`.
3. **Short pages** — a screen only arranges widgets; each block is its own file in `widgets/`.
4. **Data through repositories** — pages never call `http` or Firebase directly.
5. **Responsive** — `context.screen` scales the design sizes; content is limited to 560 px on tablets.

## Roadmap

- [ ] More prophets stories (currently 6: Adam, Idris, Nuh, Hud, Salih, Yusuf)
- [ ] Real adhan audio for notifications
- [ ] Active “font size” setting in the profile
- [ ] Quran bookmarks and search
- [ ] Choice of prayer calculation method

## Credits

- Design: **“Kairouan”** design system ([`design/DESIGN.md`](design/DESIGN.md)) with liquid-glass surfaces
- Quran text: [alquran.cloud](https://alquran.cloud) · Hadith: [hadith-api](https://github.com/fawazahmed0/hadith-api) ·
  Athkar: [azkar-api](https://github.com/nawafalqari/azkar-api) · Prayer times & qibla: [Aladhan](https://aladhan.com)
- Fonts: Readex Pro, Amiri, Reem Kufi (Google Fonts)

<div align="center">

Made with ❤️ in Sfax, Tunisia

</div>
