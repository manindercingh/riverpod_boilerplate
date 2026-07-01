# Flutter Boilerplate

A reusable Flutter starter extracted from a production app structure.

## Preserved Foundations

- Clean architecture feature layout
- Riverpod state management
- GetIt dependency injection
- Dio networking, interceptors, response wrappers, and retry support
- Shared preferences storage helper
- Environment configuration via `.env`
- English and Arabic localization
- Centralized routes
- Theme, color tokens, asset constants, and custom fonts
- Reusable shared widgets, loaders, dialogs, helpers, validators, and extensions

## Startup Flow

The boilerplate currently runs:

```text
Splash Screen -> Login Screen
```

When `BASE_URL` is empty, login uses a mock-ready success response so the app can run before a real API is connected.

## Setup

1. Copy `.env.example` values into `.env` and replace them for your project.
2. Run `flutter pub get`.
3. Run `flutter gen-l10n` after changing ARB localization files.
4. Run `flutter analyze` and `flutter test` before shipping changes.

## Future Feature Development

Add new features under `lib/features/<feature>` using the existing `data`, `domain`, and `presentation` boundaries. Keep user-facing strings in `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`.
