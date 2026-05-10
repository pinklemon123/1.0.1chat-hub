# TalkHub App

TalkHub App is a Flutter campus collaboration prototype. It focuses on project/team discovery, posts, notifications, profile pages, chat, events, and lightweight admin flows.

## Tech Stack

- Flutter / Dart
- Material UI
- Mock data services under `lib/data` and `lib/services`
- Static assets configured in `pubspec.yaml`

## Project Structure

```text
lib/
  data/       Mock data for posts, users, events, and teams
  models/     Shared data models
  pages/      App screens and screen-specific widgets
  services/   Mock service layer
  theme/      App theme
  widgets/    Reusable UI components
docs/
  api.md      Draft backend API notes
assets/
  icons/      App icon assets
  images/     App image assets
  mock/       Mock asset placeholders
```

## Git Rules

The repository keeps source code and project manifests, especially:

- `lib/**/*.dart`
- `pubspec.yaml`
- `pubspec.lock`
- `analysis_options.yaml`
- `assets/`
- `docs/`

Generated files, local IDE state, Flutter build output, and local design/source material exports are ignored by `.gitignore`.

## Run Locally

```bash
flutter pub get
flutter run
```

## Notes

This is currently a prototype using local mock data. Backend API ideas are documented in `docs/api.md`.
