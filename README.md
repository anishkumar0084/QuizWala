<div align="center">

# NebulaQuiz AI (QuizWala) — Mobile App

**AI-powered daily quiz, competitive 1v1 live battle, and exam-prep mobile application built with Flutter & Clean Architecture.**

[![Flutter](https://img.shields.io/badge/Flutter-3.10%2B-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.7%2B-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Riverpod](https://img.shields.io/badge/State-Riverpod%203.x-2D7DD2)](https://riverpod.dev)
[![Architecture](https://img.shields.io/badge/Architecture-Clean%20%2B%20Feature--First-22C55E)](#architecture)
[![Real-Time](https://img.shields.io/badge/Real--Time-Socket.IO-010101?logo=socket.io&logoColor=white)](#key-features)
[![Firebase](https://img.shields.io/badge/Firebase-Analytics%20%7C%20Crashlytics%20%7C%20FCM-FFCA28?logo=firebase&logoColor=black)](#tech-stack)
[![Localization](https://img.shields.io/badge/i18n-English%20%7C%20Hindi-8B5CF6)](#localization)

[Backend API Repository](https://github.com/anishkumar0084/QuizWall_Backened) · [Admin Panel Repository](https://github.com/anishkumar0084/QuizWala_admin) · [Report a Bug](https://github.com/anishkumar0084/QuizWala/issues)

</div>

---

## Overview

**NebulaQuiz AI (QuizWala)** is a cross-platform Flutter application designed for daily learning and competitive exam preparation (NEET, JEE, UPSC, CAT, GATE, and general knowledge). It combines AI-generated quizzes, real-time 1v1 multiplayer battles, streaks, quests, global leaderboards, in-app power-ups, and bilingual support (English & Hindi) on top of a maintainable **feature-first Clean Architecture**.

This repository is the **mobile client** of a three-part production system:

| Service | Stack | Repository |
| :--- | :--- | :--- |
| **Mobile App** (this repo) | Flutter, Dart, Riverpod, GoRouter, Dio, Socket.IO | [`QuizWala`](https://github.com/anishkumar0084/QuizWala) |
| **Backend API** | Node.js, TypeScript, Express, PostgreSQL, Redis, Socket.IO, Gemini AI | [`QuizWall_Backened`](https://github.com/anishkumar0084/QuizWall_Backened) |
| **Admin Ops Panel** | React 18, TypeScript, Vite, Tailwind CSS, Zustand, Recharts | [`QuizWala_admin`](https://github.com/anishkumar0084/QuizWala_admin) |

---

## Engineering Highlights

- **Strict Feature-First Clean Architecture:** Every feature is isolated into `data/`, `domain/`, and `presentation/` layers with `dartz` `Either` error handling, making business logic independently testable and decoupled from UI/frameworks.
- **Fast Non-Blocking Startup:** Network bootstrap tasks run asynchronously so the app renders immediately without hanging on the splash screen.
- **Offline-Resilient Flows:** Remote data sources fall back cleanly when the network is unavailable, paired with `connectivity_plus` awareness.
- **Real-Time 1v1 Multiplayer:** WebSocket-powered matchmaking, live timers, opponent progress indicators, and reconnect state recovery via `socket_io_client`.
- **Production Security & Release Readiness:** Uses `flutter_secure_storage` for tokens, `firebase_app_check` for bot/tamper protection, and keystore-based release signing (`key.properties`).
- **Observability & Monetization Ready:** Integrated Firebase Analytics, Crashlytics, FCM push notifications, local timezone-aware notifications, Google Mobile Ads, and RevenueCat (`purchases_flutter`).

---

## Key Features

- **Authentication & Onboarding:** Email/password auth, Google Sign-In, OTP password reset, study-goal onboarding, and anonymous guest play support.
- **AI-Powered Quizzes:** Category-based quizzes, difficulty selection, daily challenges, AI question explanations, and a **Practice Mistakes** mode.
- **Live 1v1 Battles:** Real-time matchmaking (`quick`, `classic`, `ranked`, `sudden` modes) synced over Socket.IO with automatic reconnection.
- **Friend Challenges:** Generate shareable challenge codes and compete head-to-head asynchronously.
- **Gamification & Economy:** Daily streaks, rewards, lives/hearts system, achievements, daily quests, and a gem shop with power-ups (`50/50`, `Skip`, `Double Dip`, `Time Freeze`, `Lives Refill`).
- **Leaderboards & Search:** Global and exam-goal-filtered leaderboards plus player search and public profiles.
- **Polished UX & Animations:** Lottie animations, `flutter_animate`, shimmer loading states, `fl_chart` analytics, sound effects (`audioplayers`), SVG visuals, and Google Fonts.
- **Bilingual Support:** Full internationalization in **English (`en`)** and **Hindi (`hi`)** using Flutter's `gen-l10n` and ARB files.

---

## Architecture

```mermaid
flowchart TB
    subgraph Presentation["Presentation Layer"]
        UI["Screens & Widgets"]
        RN["Riverpod Notifiers / Providers"]
        GR["GoRouter (ShellRoute + Auth Guards)"]
    end

    subgraph Domain["Domain Layer"]
        UC["Use Cases"]
        ENT["Entities"]
        RI["Repository Interfaces (Either)"]
    end

    subgraph Data["Data Layer"]
        REP["Repository Implementations"]
        RDS["Remote Data Sources (Dio / Socket.IO)"]
        LDS["Local Data Sources (SecureStorage / SharedPrefs)"]
    end

    subgraph External["External Services"]
        API["QuizWala Backend API (REST + WebSocket)"]
        FB["Firebase (FCM, Analytics, Crashlytics, App Check)"]
        MON["AdMob & RevenueCat"]
    end

    UI --> RN --> UC --> RI
    GR --> UI
    REP -. implements .-> RI
    UC --> ENT
    REP --> RDS --> API
    REP --> LDS
    UI --> FB
    UI --> MON
```

### Folder Structure

```text
QuizWala/
├── android/ & ios/               # Native platform configs & release signing
├── assets/                       # Images, Lottie animations, sound effects
├── lib/
│   ├── app/
│   │   ├── app.dart              # Root MaterialApp configuration
│   │   ├── router/               # GoRouter setup, route names, navigator keys
│   │   └── theme/                # Design tokens, colors, typography, gradients
│   ├── core/                     # Shared infra: network (Dio), storage, ads, audio,
│   │                             # firebase, locale, notifications, payments, security, widgets
│   ├── features/                 # Feature-first Clean Architecture modules:
│   │   ├── auth/                 #   {data, domain, presentation}
│   │   ├── battle/               #   Real-time 1v1 Socket.IO battles
│   │   ├── galaxy_more/          #   Additional tools & utilities
│   │   ├── home/                 #   Home dashboard & shell navigation
│   │   ├── leaderboard/          #   Global & study-goal rankings
│   │   ├── notifications/        #   In-app & push notification flows
│   │   ├── onboarding/           #   First-run & exam-goal selection
│   │   ├── profile/              #   Profile, avatar, shop, achievements
│   │   ├── quests/               #   Daily quests & claimable rewards
│   │   ├── quiz/                 #   Quizzes, daily challenge, mistakes, friend challenges
│   │   ├── search/               #   Player & content search
│   │   └── splash/               #   Non-blocking startup screen
│   ├── l10n/                     # app_en.arb, app_hi.arb & generated localizations
│   ├── firebase_options.dart     # FlutterFire generated config
│   └── main.dart                 # App entrypoint
├── test/                         # Unit & widget tests
├── l10n.yaml                     # Localization generation config
└── pubspec.yaml                  # Dependencies & assets (v1.0.1+6)
```

---

## Tech Stack

| Category | Packages / Tools |
| :--- | :--- |
| **Framework & Language** | Flutter `3.10+`, Dart `3.7+` |
| **State Management** | `flutter_riverpod 3.x`, `riverpod_annotation`, `riverpod_generator` |
| **Navigation** | `go_router` (with `ShellRoute` & auth-aware redirects) |
| **Networking & Real-Time** | `dio`, `socket_io_client`, `connectivity_plus` |
| **Functional & Equality** | `dartz` (`Either`), `equatable` |
| **Storage & Security** | `flutter_secure_storage`, `shared_preferences`, `firebase_app_check` |
| **Auth & Cloud** | `google_sign_in`, `firebase_core`, `firebase_analytics`, `firebase_crashlytics`, `firebase_messaging` |
| **Notifications** | `flutter_local_notifications`, `timezone`, `flutter_timezone`, `permission_handler` |
| **UI & Media** | `flutter_animate`, `lottie`, `shimmer`, `fl_chart`, `flutter_svg`, `cached_network_image`, `google_fonts`, `audioplayers`, `image_picker` |
| **Monetization & Growth** | `google_mobile_ads`, `purchases_flutter` (RevenueCat), `in_app_review`, `share_plus`, `url_launcher` |
| **Testing & Tooling** | `flutter_test`, `mocktail`, `flutter_lints`, `build_runner`, `flutter_launcher_icons` |

---

## Getting Started

### Prerequisites

- Flutter SDK `3.10+` (stable channel)
- Dart SDK `3.7+`
- Android Studio / Xcode for running on emulator or physical device
- Running instance of [`QuizWall_Backened`](https://github.com/anishkumar0084/QuizWall_Backened) (optional — offline fallback is supported for UI flows)

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/anishkumar0084/QuizWala.git
cd QuizWala

# 2. Install Flutter dependencies
flutter pub get

# 3. Copy environment template (never commit real secrets)
cp .env.example .env      # On Windows PowerShell: copy .env.example .env

# 4. Generate localization files (English & Hindi)
flutter gen-l10n

# 5. (Optional) Run code generation if modifying Riverpod annotations
dart run build_runner build --delete-conflicting-outputs
```

### Running the App

The app reads `API_BASE_URL` at compile time via `--dart-define`:

```bash
# Local backend (iOS simulator / desktop / port-forwarded Android)
flutter run --dart-define=API_BASE_URL=http://127.0.0.1:3000/v1

# Android emulator connecting to host machine
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000/v1

# Custom staging or production backend
flutter run --dart-define=API_BASE_URL=https://api.yourdomain.com/v1
```

---

## Environment Variables

See [`.env.example`](.env.example) for reference keys:

| Key | Purpose |
| :--- | :--- |
| `API_BASE_URL` | Backend API base URL ending with `/v1` (passed via `--dart-define`) |
| `GEMINI_API_KEY` | Optional AI configuration key (production AI calls are proxied via backend) |
| `ADMOB_APP_ID_ANDROID` | Google AdMob Android App ID |
| `ADMOB_BANNER_ID` | AdMob banner ad unit ID |
| `ADMOB_INTERSTITIAL_ID` | AdMob interstitial ad unit ID |
| `ADMOB_REWARDED_ID` | AdMob rewarded ad unit ID |

> **Security Note:** `.env`, signing keystores, and `key.properties` should never be committed to public version control.

---

## Localization

Localization strings live under `lib/l10n/`:

- `app_en.arb` — English (template)
- `app_hi.arb` — Hindi

After editing `.arb` files, regenerate bindings with:

```bash
flutter gen-l10n
```

---

## Testing & Quality Checks

```bash
# Run static analysis
flutter analyze

# Run unit and widget tests
flutter test
```

### Building a Release Artifact

```bash
# Configure android/key.properties before building signed releases
flutter build appbundle --release --dart-define=API_BASE_URL=https://api.yourdomain.com/v1
```

---

## Author

**Anish Kumar**
- GitHub: [@anishkumar0084](https://github.com/anishkumar0084)
- Companion Repos: [Backend API](https://github.com/anishkumar0084/QuizWall_Backened) · [Admin Panel](https://github.com/anishkumar0084/QuizWala_admin)

If you found this project useful or interesting, consider giving it a ⭐ on GitHub!
