# Finora AI — iOS preparation

This branch prepares the existing static Finora web app for a Capacitor-based iOS target.

## Current architecture
- Existing product UI: `index.html` (single-page static application).
- Existing hosting: GitHub Pages / PWA.
- Authentication and cloud data: Supabase.
- Native iOS project: not generated yet.

## Build on macOS
1. Install Node.js LTS and Xcode.
2. Clone this repository and check out `ios-preparation`.
3. Run `npm install`.
4. Run `npm run cap:add:ios` once to generate the native iOS project.
5. For subsequent web changes run `npm run cap:sync`.
6. Run `npm run cap:open:ios` to open Xcode.
7. Set signing team and bundle identifier `com.finora.ai`, then run on a physical iPhone.

## Before TestFlight
- Confirm bundle ID and Apple Developer account.
- Configure native URL scheme / universal links for Supabase OAuth callbacks.
- Implement native Face ID session lock, speech capture, local notifications, document picker and share sheet.
- Add account deletion, data export and privacy policy.
- Audit Supabase RLS and ensure no service-role key is ever shipped in the app.
- Complete App Store privacy disclosures and screenshots.

## Important
This setup is a starting point, not a finished or signed iOS app. It does not yet implement native plugins or guarantee App Store approval. Xcode on macOS (local or cloud) is required to generate, sign, run and upload the iOS build. TestFlight itself has no separate fee, but App Store Connect distribution requires Apple Developer Program membership.
