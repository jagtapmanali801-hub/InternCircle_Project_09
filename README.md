# InternCircle Project 09 — Login and Signup Screens with Validation

A Flutter UI-only practice project built to match the Project 09 learner guide.

## Features
- Login and signup screens with a switch between tabs
- Email validation (must be a valid email with @ and a dot after it)
- Password minimum length of 8 characters
- Show/hide password controls
- Signup name and confirm-password validation
- Terms checkbox validation
- Password strength score using length, mixed case, digits and symbols
- Friendly validation messages and success SnackBars
- No credentials are stored or sent anywhere

## Run in DartPad
1. Open https://dartpad.dev/
2. Choose Flutter.
3. Replace the starter code in `main.dart` with the contents of this project's `lib/main.dart` (or paste the file contents).
4. Press Run. This project uses only Flutter SDK packages; no extra dependency is required.
5. Use DartPad's Share option to create a shareable demo link.

## Run locally
Install Flutter, then:
```bash
flutter pub get
flutter run -d chrome
```

## Suggested test cases
- Empty email and password: required-field messages appear.
- Email `wrong-email`: invalid email message appears.
- Password `short`: minimum 8 characters message appears.
- Signup passwords that differ: mismatch message appears.
- Signup without accepting terms: friendly terms message appears.
- A valid-looking form: success SnackBar appears.

## Privacy
This is a UI-only learning exercise. It does not create accounts, authenticate users, store credentials, or send form data to a server.
