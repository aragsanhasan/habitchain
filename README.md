# HabitChain

Keep streaks alive for habits that matter.

## Problem
Motivation fades without visible progress.

## What makes it smart
Compares the current streak to your target and warns before a chain breaks.

## Run
The platform folders are not included. Generate them once, then run:
```
flutter create .
flutter pub get
flutter run
```
Tests: `flutter test`

## Structure
- `lib/domain` – scoring and insights (the part worth showing judges)
- `lib/data` – local storage and sample data
- `lib/state` – app state
- `lib/screens`, `lib/widgets` – UI

## Demo limits
Data stays on the device. Sample data is made up.

## Ideas to build next
- One-tap check-in
- Reminders
- Calendar heatmap
