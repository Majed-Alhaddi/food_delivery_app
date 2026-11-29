# Sufra — food delivery app

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Provider](https://img.shields.io/badge/State-Provider-D9502B?style=for-the-badge)

A food delivery app built with Flutter and Firebase. Browse the menu, customize your order, pay with a mock card, and track it until it arrives.

> Demo project: the menu is hardcoded and payment is simulated.

## Screenshots

<p align="center">
  <img src="docs/screenshots/1.png" width="18%" />
  <img src="docs/screenshots/2.png" width="18%" />
  <img src="docs/screenshots/3.png" width="18%" />
  <img src="docs/screenshots/4.png" width="18%" />
  <img src="docs/screenshots/5.png" width="18%" />
</p>

## Features

- Onboarding shown on first launch
- Email and password sign in with Firebase
- Menu with categories, search and favorites
- Food details with add-ons
- Cart saved on the device
- Mock card payment
- Orders saved to your account, with live tracking, history, reorder and cancel
- Light and dark themes

## Built With

Flutter, Firebase (Auth and Firestore), Provider, and local storage on the device for the cart, favorites and settings.

## Architecture

Feature-first clean architecture: each feature keeps its own data, models, state and UI, and shared code lives in `core`.

```text
lib/
  main.dart
  app.dart
  core/                 Shared code
    theme/              Colors, text styles, themes
    constants/          Spacing, radius, images, strings
    widgets/            Reusable widgets
    utils/              Formatters and validators
  features/
    auth/               data, presentation
    onboarding/         providers, presentation
    menu/               data, models, providers, presentation
    cart/               models, providers, presentation
    payment/            presentation
    order/              data, models, providers, presentation
    settings/           presentation
```

Inside each feature:

- `data/` talks to Firebase or holds static data
- `models/` plain data classes
- `providers/` state and logic (Provider)
- `presentation/` pages and small widgets

## Run

```bash
flutter pub get
flutter run
```

Set up your own Firebase project with `flutterfire configure` and enable Email/Password sign in.