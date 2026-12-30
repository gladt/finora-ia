# Finora AI — iOS preparation

## Current state
The production app is a static web app (HTML/CSS/JavaScript) hosted on GitHub Pages, with Supabase authentication and data access. It is not yet a native iOS project and there is no Xcode project in this repository.

## Recommended route
Use Capacitor to package the existing web experience as an iOS app, then add native capabilities where they materially improve the product. Keep the web app as the shared UI and backend client; do not duplicate business logic.

## Before generating the iOS project
- Confirm the final bundle identifier (proposed: `com.finora.ai`).
- Confirm the Apple Developer account holder and App Store seller name.
- Add a public privacy policy and support contact.
- Audit Supabase Row Level Security for every user-owned table.
- Move any privileged credentials off the client. Only the Supabase publishable key belongs in the app.
- Add account deletion and data export flows.
- Verify authentication redirect/deep-link handling for the native app.
- Test offline behavior and conflict-safe sync before enabling offline writes.

## Native capabilities to implement
1. Face ID / device passcode for re-opening an authenticated session.
2. Native speech capture and transcription with visible recording state and user confirmation before creating a transaction.
3. Local notifications for user-configured bill and budget reminders.
4. Native share sheet and document picker for CSV/PDF statement import.
5. Haptics for primary actions, with a setting to disable them.

## Release path
1. Create the Capacitor project and iOS target.
2. Configure bundle ID, signing, icons, launch screen, URL schemes and associated domains.
3. Build and run on a physical iPhone.
4. Complete privacy disclosures, age rating, screenshots, support URL and review notes in App Store Connect.
5. Upload a build and test with TestFlight.
6. Fix issues found in testing, then submit for App Review.

## Build requirement
A signed iOS build requires Xcode on a Mac or a compatible macOS cloud build service. TestFlight distribution also requires Apple Developer Program membership. No signing certificates, Apple account credentials, or provider secrets should be committed to this repository.
