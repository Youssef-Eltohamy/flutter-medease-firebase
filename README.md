# MedEase Firebase

MedEase Firebase is a Flutter reference app with MedEase-branded onboarding and Firebase-backed email/password authentication, Google Sign-In, password reset, and sign-out flows.

> This is an archived, unmaintained reference project. Its `pubspec.yaml` declares the Dart SDK constraint `^3.6.2`.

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

The real Firebase configuration files are intentionally gitignored: `android/app/google-services.json`, `lib/firebase_options.dart`, and `firebase.json`. Their tracked `.example` counterparts show the required structure without project values.

Create and configure your own Firebase project with `flutterfire configure`, or copy each `.example` file, remove the `.example` suffix, and fill in your own values. Do not commit the resulting real configuration files.

## Running it

```bash
flutter pub get
flutterfire configure
flutter run
```

Use a Flutter installation compatible with the declared Dart SDK constraint. The project was written against older SDK and package constraints, so current Flutter tooling may require compatibility adjustments.

## Screenshots

![Get started screen](ui%20pic/Get%20Started.png)

![Sign-in screen](ui%20pic/Sign%20in.png)

![Sign-up screen](ui%20pic/sign%20up.png)

## License

Licensed under the [MIT License](LICENSE).
