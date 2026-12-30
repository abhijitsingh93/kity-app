# kitty_manager

A Kitty Manager app for organizing offline kitty groups, members, installments,
draws, auctions, payouts, reports, backups, and local security.

For complete setup and feature instructions, see the
[Kitty Manager User Manual](docs/user-manual.md).

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Representative performance baseline

Release-screen transition measurements use a representative local dataset of:

- 12 active kitties
- 24 members
- 24 active slots
- 144 cycles
- 3,456 installment dues
- 3,456 or fewer payment entries
- 144 payout or auction records

Supported test baselines are Android API 35 on a physical mid-range ARM64 device
and iOS 18 on a supported physical iPhone. Initialized local screen transitions
must complete in under 100 ms with no network dependency. Record any measured
release-build regression together with the device, OS, dataset size, and frame
timing before accepting the build.

## Verification status

- Full Flutter unit/widget/integration test suite: passed (57 tests).
- `flutter analyze`: passed with no issues.
- Android NDK: `28.2.13676358` installed.
- Android APK build: blocked in this environment because `dl.google.com`
  and Google Maven artifacts cannot be resolved.
- iOS build/device verification: unavailable on the current Windows host.
- Release transition timing: requires physical Android and iOS devices and
  therefore could not be measured in this environment.
