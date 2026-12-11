# Secure Door Access Control using FaceOnLive SDK Flutter Dart

## Where this fits

Access decisions depend on an enrolment list. Keep that list on the on-premise server and make the allow or deny call there, not in the browser or on the door panel.

Grant building and room access with on-premise face recognition and anti-spoofing.

Start here if you need secure door access control in a Flutter (Dart) app. It wires the FaceOnLive SDK into a simple capture flow you can extend.

## Getting started

1. Download the SDK files from [Face-Recognition-SDK-Flutter releases](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter/releases).
2. Request a license key from [FaceOnLive](https://solutions.faceonlive.si) and keep it out of source control.
3. Add the SDK following the integration guide in [Face-Recognition-SDK-Flutter](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter).
4. Open the project in VS Code or Android Studio with the Flutter extension and run it on a test device.

Tip: Run `flutter doctor` before you start so missing toolchains show up early.

## Key features

- Turnstile and door controller integration
- 1:N identification against an enrolled staff list
- Fully on-premise, no cloud dependency
- Built on the [FaceOnLive SDK](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter), written in Dart
- Includes starter Dart source files for the app

## What you need

- Flutter SDK
- An Android or iOS test device
- The FaceOnLive Flutter plugin from its repository

## See also

- [Face Recognition SDK](https://solutions.faceonlive.si)
- [Face Liveness Detection SDK](https://solutions.faceonlive.si)
- [ID Card and Passport Recognition SDK](https://solutions.faceonlive.si)

## What's inside

```
door-access-flutter/
├── README.md
├── .gitignore
├── lib/main.dart
├── lib/verification_service.dart
└── pubspec.yaml
```

## Security and privacy

- Never commit license keys, secrets or customer images.
- Test liveness and matching with consented test data only.

## Feedback

Found something off? Open an issue here. Engine questions belong in [Face-Recognition-SDK-Flutter](https://github.com/FaceOnLive/Face-Recognition-SDK-Flutter).
