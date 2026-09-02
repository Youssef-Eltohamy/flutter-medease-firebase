<div align="center">
  <img src="docs/banner.png" alt="MedEase Firebase banner" width="100%">
</div>

<h3 align="center">A Flutter healthcare app UI with Firebase email/password and Google sign-in, built as a graduation project.</h3>

<p align="center">
  <a href="./LICENSE"><img alt="license" src="https://img.shields.io/github/license/Youssef-Eltohamy/flutter-medease-firebase?style=flat-square&labelColor=343b41"></a>
  <img alt="platform" src="https://img.shields.io/badge/platform-Flutter-02569B?style=flat-square&labelColor=343b41&logo=flutter&logoColor=white">
  <img alt="backend" src="https://img.shields.io/badge/backend-Firebase-FFCA28?style=flat-square&labelColor=343b41&logo=firebase&logoColor=white">
  <img alt="status" src="https://img.shields.io/badge/status-archived-lightgrey?style=flat-square&labelColor=343b41">
</p>

<p align="center">
  <a href="#screenshots">Screenshots</a> ·
  <a href="#tech-stack">Tech stack</a> ·
  <a href="#firebase-setup">Firebase setup</a> ·
  <a href="#running-it">Running it</a> ·
  <a href="#license">License</a>
</p>

## What it is

MedEase is a graduation project (2025): a bilingual (Arabic and English) Flutter app for a healthcare booking experience, doctor search and profiles, and appointment scheduling. This repo is the front end plus a Firebase authentication layer: email/password sign-up and sign-in, Google Sign-In, password reset, and sign-out, wired through `firebase_auth` with a Firestore and Storage backend ready for the rest of the app's data. It is an archived, unmaintained reference project; its `pubspec.yaml` declares the Dart SDK constraint `^3.6.2`.

## Screenshots

<table>
  <tr>
    <td width="33%"><img src="docs/screens/get-started.png" alt="Get started screen"></td>
    <td width="33%"><img src="docs/screens/sign-in.png" alt="Sign in screen"></td>
    <td width="33%"><img src="docs/screens/home.png" alt="Home screen"></td>
  </tr>
  <tr>
    <td align="center"><b>Get started</b><br>Onboarding entry point.</td>
    <td align="center"><b>Sign in</b><br>Email/password and Google auth.</td>
    <td align="center"><b>Home</b><br>Doctor categories and quick actions.</td>
  </tr>
  <tr>
    <td width="33%"><img src="docs/screens/search.png" alt="Search screen"></td>
    <td width="33%"><img src="docs/screens/doctor-profile.png" alt="Doctor profile screen"></td>
    <td width="33%"><img src="docs/screens/doctor-schedule.png" alt="Doctor schedule screen"></td>
  </tr>
  <tr>
    <td align="center"><b>Search</b><br>Find doctors by specialty.</td>
    <td align="center"><b>Doctor profile</b><br>Bio, ratings, and booking entry.</td>
    <td align="center"><b>Doctor schedule</b><br>Pick an available appointment slot.</td>
  </tr>
</table>

## Tech stack

- Flutter and Dart
- Firebase: `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`, and `firebase_messaging`
- Google authentication: `google_sign_in`
- UI packages: `awesome_dialog`, `google_fonts`, `font_awesome_flutter`, and `cupertino_icons`

## Project structure

```text
lib/
├── app_router.dart
├── custom_function.dart
├── firebase_options.dart
├── main.dart
├── constant/
│   └── strings.dart
├── screens/
│   ├── forgot_password_screen.dart
│   ├── home_screen.dart
│   ├── medease_welcome_screen.dart
│   ├── sign_in_screen.dart
│   └── sign_up_screen.dart
└── widgets/
    ├── custom_awesome_dialog.dart
    ├── custom_background.dart
    ├── custom_button_auth.dart
    ├── custom_email_form_field.dart
    ├── custom_logo.dart
    ├── custom_password_form_field.dart
    └── custom_snack_bar.dart
```

## Firebase setup

The real Firebase configuration files are intentionally gitignored: `android/app/google-services.json`, `lib/firebase_options.dart`, and `firebase.json`. Their tracked `.example` counterparts (`google-services.json.example`, `firebase_options.dart.example`, `firebase.json.example`) show the required structure without project values.

Create and configure your own Firebase project with `flutterfire configure`, or copy each `.example` file, remove the `.example` suffix, and fill in your own values. Do not commit the resulting real configuration files.

## Running it

```bash
flutter pub get
flutterfire configure
flutter run
```

Use a Flutter installation compatible with the declared Dart SDK constraint. The project was written against older SDK and package constraints, so current Flutter tooling may require compatibility adjustments.

## Status

Archived reference project from a 2025 graduation build. Not maintained; kept public as a portfolio sample of the auth flow and app structure.

## License

Licensed under the [MIT License](LICENSE).
