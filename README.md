# Pocket — Mobile Wallet Prototype

A Cash App–inspired, original design and demo wallet for iOS and Android. This project does **not** copy Cash App branding, move real funds, connect to a bank, or claim to be a financial institution.

## Projects

- `ios/` — SwiftUI iOS app
- `android/` — Jetpack Compose Android app

## Features

- Balance overview
- Send and receive demo money
- Recent activity
- Add-funds and withdrawal simulation
- Person search and recipient selection
- Transaction confirmation
- Profile and security settings
- Dark green visual theme with original branding

## Running

### iOS

Requirements: macOS, Xcode 16+, iOS 17+.

```bash
open ios/Package.swift
```

Choose an iPhone simulator and run the `Pocket` scheme.

### Android

Requirements: Android Studio, JDK 17+, Android SDK 35.

```bash
cd android
./gradlew assembleDebug
```

Open `android/` in Android Studio and run `app` on an emulator or device.

## Demo behavior

Balances and transactions exist only in memory. Closing or restarting the app resets the demo state. No credentials, banking data, or real payment data are collected.
