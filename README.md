# Ton ni

Ton ni is a Flutter app for discovering and contributing local public amenities — restrooms, trash bins, water dispensers, and laundromats — on an interactive map. Users browse pins, check details and ratings, report problems, and suggest new places, while an admin reviews submissions to keep the map accurate.

## Key features

- **Map-first browsing** — opens on your current location, with address search, normal/hybrid map views, and multi-select category filters. Markers come live from Firestore and recolor by status (pending, broken, or available).
- **Rich listings** — photos, description, free/paid status and payment method, toilet style, amenities (tissue, bidet, soap), accepted trash types and location, water types, laundry amenities, and cooling system.
- **Ratings** — 1–5 stars per user per place, with a running average shown on the place details sheet.
- **Community reports** — flag a broken, dirty, or closed spot into an admin review queue; the place is only marked broken after an admin confirms it.
- **Contributions** — log in to drop a pin at the map center, add details and a photo (uploaded to Firebase Storage), and submit; new points start as *pending* until approved.
- **Accounts** — email/password sign-up with email verification, Google sign-in, guest browsing, and editable display name. Admin access is granted by email (see `lib/constants.dart`).
- **Admin dashboard** — approve or delete points, toggle a place as broken, and review/close reports.
- **Polish** — one-time onboarding tutorial (remembered with `SharedPreferences`), Thai-language UI, and builds for Android, iOS, Web, Windows, macOS, and Linux.

## Tech stack

- **Flutter / Dart** — Material 3, Google Fonts (Kanit)
- **Firebase** — Authentication (email + Google), Cloud Firestore, Storage
- **Location & maps** — `google_maps_flutter`, `geolocator`, `geocoding`
- **Other** — `image_picker`, `url_launcher`, `shared_preferences`
- **Dev tooling** — `flutter_test`, `flutter_lints`, `flutter_launcher_icons`

## Testing & static analysis

There is **no automated test suite checked in yet** — there is no `test/` directory — so `flutter test` currently has nothing to run. The project is set up for Flutter's built-in tooling:

- `flutter test` — unit and widget tests (add tests under `test/`)
- `flutter analyze` — static analysis using the included `flutter_lints` rules
- Manual QA — run on a device/emulator and exercise map browsing, authentication, pin submission, and admin moderation.

## Getting started

```bash
flutter pub get
flutter run
```

Firebase is initialized in `lib/main.dart` (`Firebase.initializeApp()`), so the Firebase config must be present for the platform you build (the Android `google-services.json` is already included; add the matching iOS/Web config if you target those platforms).