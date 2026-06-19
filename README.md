# QuizWala

Daily quiz app for the Indian market — Flutter, Clean Architecture (feature-first), Riverpod, GoRouter, Dio.

## Prerequisites

- Flutter 3.10+ (stable)
- Dart 3.x
- Android Studio / Xcode for device builds

## Setup

1. Clone the repo and open the project folder.
2. Install dependencies:

   ```bash
   flutter pub get
   ```

3. Copy environment template (optional; API uses compile-time defaults if unset):

   ```bash
   copy .env.example .env
   ```

   For a real backend, pass `API_BASE_URL` via `--dart-define` when running or configure your IDE.

4. Generate localizations (usually automatic on build):

   ```bash
   flutter gen-l10n
   ```

5. Run the app:

   ```bash
   flutter run
   ```

## Architecture

- **Presentation:** Riverpod Notifiers per feature.
- **Domain:** entities, repository interfaces, use cases; results use `Either` from `dartz`.
- **Data:** Dio `ApiClient`, remote/local datasources, repository implementations.
- **Core:** networking, storage, errors, shared widgets, providers.
- **Routing:** `GoRouter` with `ShellRoute` for `/home` and auth-based redirects.

Remote APIs fall back to safe mock/sample data when the network is unavailable so flows remain testable offline.

## Environment variables

See `.env.example` for keys (AdMob, Gemini, API base). Do not commit real secrets; `.env` is gitignored.

## Folder structure

`lib/` is organized as `app/` (theme, router), `core/`, `features/<feature>/{data,domain,presentation}/`, and `l10n/` for ARB files.

## Tests

```bash
flutter test
flutter analyze
```
