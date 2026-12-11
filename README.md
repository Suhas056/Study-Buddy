# AI Study Buddy 📚

A Flutter-based study companion prototype exploring how AI features can support a more focused learning workflow.

## Overview

AI Study Buddy is a student-oriented application concept built with Flutter. The repository currently contains the app shell, a custom dark theme, splash/auth entry flow, and Firebase initialization. It is being developed as a prototype; features and integrations should be treated as in-progress unless implemented in the code.

## Tech Stack

- **Flutter / Dart** — cross-platform app UI
- **Firebase Core** — application initialization
- **Firebase App Check** — currently configured with debug providers for development
- **Material** — app UI and theming

## Current Setup

The app initializes Flutter bindings, initializes Firebase using generated platform options, activates App Check in debug mode, and launches the app with a custom dark theme and splash screen.

## Run Locally

1. Install Flutter and set up an emulator or connected device.
2. Clone this repository:
   ```bash
   git clone https://github.com/Suhas056/Study-Buddy.git
   cd Study-Buddy
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Configure Firebase for your own project using FlutterFire and ensure the generated configuration is present.
5. Run:
   ```bash
   flutter run
   ```

> App Check is configured with debug providers in the current code. Use the appropriate provider configuration before deploying a production build.

## Feature Status

| Area | Present in repository | Integration status |
|---|---|---|
| Splash and sign-in/sign-up screens | Flutter screens and auth service | Firebase-backed; configure your own Firebase project |
| AI tutor chat | `AIService` with chat session | Uses Firebase AI / Google AI; requires service setup and network |
| Study material PDF utilities | Download, extract text, open, and delete helpers | Implemented service layer; app workflow may still be evolving |
| VTOP student/subject/material interface | Abstract service plus `MockVtopService` | **Mock data only**; no authenticated live VTOP connection is represented |
| Progress, profile, subjects, home | Screen and widget structure | Prototype UI; verify each screen's data wiring before treating it as production functionality |
| Quizzes, flashcards, personalized plans | Product direction | Not claimed as fully implemented in this repository |

## Try the Prototype

Once Firebase configuration is in place and the app is running:

1. Launch the app and inspect the animated splash/auth entry flow.
2. Configure and test Firebase authentication with your own project.
3. Explore the subject, profile, progress, AI, and VTOP-oriented screens.
4. Treat the VTOP content as mock/sample data unless you replace the mock service with a real, authorized integration.

## Quality Checks

From the project root, run:

```bash
flutter analyze
flutter test
```

The widget smoke test checks that the app builds its branded splash screen. It does not validate Firebase credentials, live AI requests, or a real VTOP integration.

## Project Direction

The intended learning experience includes AI-assisted study workflows such as working with learning materials, summaries, quizzes, flashcards, and study planning. These are project goals—not a claim that every feature or live integration is currently complete.

## Status

**Prototype / actively evolving.** Contributions, feedback, and suggestions are welcome.

## Author

[Suhas056](https://github.com/Suhas056)
