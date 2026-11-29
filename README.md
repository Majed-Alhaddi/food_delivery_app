# Sufra — food delivery app

A warm, feature-first Flutter food delivery demo using Provider, Firebase Auth,
Cloud Firestore and a mock card payment flow.

## Run

```bash
flutter pub get
flutter run
```

Firebase Android options are already configured in `lib/firebase_options.dart`.
For other platforms, regenerate them with the FlutterFire CLI.

## Checks

```bash
flutter analyze
flutter test
```

All menu photos are remote Unsplash URLs listed in
`lib/core/constants/app_images.dart`. There are no local image assets.
