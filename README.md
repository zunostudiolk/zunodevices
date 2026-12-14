# Zuno Devices

Explore devices you don't own.

Zuno Devices is a cross-platform Flutter application for interactive device-profile simulation, with a progressive path toward genuine OS emulation where platform, licensing, and hardware support allow it.

## Current implementation

- Responsive dashboard for mobile, tablet, and desktop.
- Catalog of 18 profiles across phones, laptops, tablets, foldables, feature phones, and watches.
- Search and category filtering.
- Interactive recreated device screen with power, home, app launch, Wi-Fi toggle, brightness, and profile information.
- Built-in app experience shells: Browser, Calculator, Calendar, Clock, Gallery, Files, Notes, Music, Settings, and Messages.
- Planned/unverified profiles are labelled clearly; they do not claim verified hardware specs or genuine OS emulation.

## Build locally

Install Flutter stable, then run:

    flutter create . --project-name zuno_devices --platforms=android,ios,web,windows,macos,linux
    flutter pub get
    flutter analyze
    flutter run

## Platform builds

    flutter build apk --release
    flutter build web --release
    flutter build windows --release
    flutter build macos --release
    flutter build linux --release
    flutter build ios --release --no-codesign

An unsigned iOS app bundle is for testing/packaging and is not an installable App Store IPA. Distribution requires Apple signing and provisioning. Production Android store distribution also requires release signing.

## Simulation scope

The initial release is an interactive recreated interface. It does not contain licensed copies of iOS, macOS, Windows, One UI, OriginOS, or other commercial operating systems. Genuine emulation will be integrated only where technically supported and legally authorized. A device profile is not proof that its named physical model has been reproduced.

## Continuous integration

GitHub Actions builds Android APK, Web, Windows, macOS, Linux, and an unsigned iOS app bundle on their respective hosted runner types. Workflow artifacts are retained for 30 days after a successful run.

Build verification: GitHub Actions validates each supported target before publishing its artifact.

CI note: analyzer informational deprecation notices do not block release builds; errors still fail the workflow.
