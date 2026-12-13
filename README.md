# Oeb Mengly — CV (Flutter)

A Flutter app that renders my CV: a dark sidebar (photo, contact, education, skills,
languages) next to a light document column (summary, work experience, projects,
interests, references) — mirroring the original PDF design.

The **phone**, **email** and **GitHub** entries are tappable links:

| Entry  | Action |
| ------ | ------ |
| Phone  | `tel:+855976792272` — opens the dialer |
| Email  | `mailto:oebmengly66@gmail.com` — opens the mail app |
| Github | `https://github.com/OebMengly25` — opens the browser |

## Run

```bash
flutter pub get
flutter run            # connected device
flutter run -d chrome  # web
```

## Build

```bash
flutter build web --release   # output in build/web
flutter build apk --release   # Android
```

## Edit the CV content

All text lives in [`lib/cv_data.dart`](lib/cv_data.dart) — change wording, dates,
skills or links there without touching the layout.

## Add the profile photo

The photo lives at `assets/images/mengly_photo.jpg` (declared in `pubspec.yaml`).
Rename or replace that file, or update the path in `lib/cv_page.dart`.

## Tests

```bash
flutter analyze
flutter test
```
