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

## Project Direction

The intended learning experience includes AI-assisted study workflows such as working with learning materials, summaries, quizzes, flashcards, and study planning. These are project goals—not a claim that every feature or live integration is currently complete.

## Status

**Prototype / actively evolving.** Contributions, feedback, and suggestions are welcome.

## Author

[Suhas056](https://github.com/Suhas056)
