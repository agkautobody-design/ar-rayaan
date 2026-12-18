# Getting Ar-Rayaan onto Google Play and the App Store

Status 17 Dec 2026. The code side is done (this change). What follows needs
the owner's accounts and keys. Nothing here has been built on a phone yet.

## Done in the repo
- Android schedules the adhan a month ahead (iOS a rolling week, the OS keeps 64), so it does not run out if the app is not opened.
- One id for both stores: `com.rhwktech.arrayaan` (Android applicationId, iOS bundle id). Permanent after the first upload.
- Android release signing reads `android/key.properties` (git-ignored). Without it the build still works with the debug key but Play refuses it.
- CI also builds the Play bundle (`.aab`, artifact `android-bundle`).
- iOS: privacy manifest (`PrivacyInfo.xcprivacy`), push entitlement (`Runner.entitlements`, production APNs), speech-recognition description, export-compliance flag.

## Owner steps: Google Play
1. Create a Play Console account (one-time fee).
2. Create an upload key: `keytool -genkey -v -keystore upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload`. Keep it and its passwords safe; never commit.
3. Create `android/key.properties` locally (keyAlias, keyPassword, storeFile, storePassword) and build `flutter build appbundle --release`, or give the key to the CI as encrypted secrets (ask Claude to wire it).
4. In Firebase (project `ar-rayaan`) add an Android app with id `com.rhwktech.arrayaan`; send Claude the app id (it is not secret). Add the SHA-1/SHA-256 of the upload key and of Play's app-signing key.
5. Play Console: Data safety form, content rating, target audience (choose adults/parents, not "children", to avoid Families-policy rules), declare `SCHEDULE_EXACT_ALARM` and the media-playback foreground service, privacy policy URL, account-deletion URL (Settings, Delete account; web link `/#/legal/delete-account`).

## Owner steps: Apple
1. Apple Developer Program account (annual fee).
2. In the developer portal create the App ID `com.rhwktech.arrayaan` with Push Notifications on; create a distribution certificate and App Store profile (or use Xcode automatic signing on a Mac).
3. App Store Connect: create the app, privacy "nutrition labels" matching `PrivacyInfo.xcprivacy`, age rating, privacy policy URL, review notes (explain Hadi/Wasia AI and the community moderation: report, block, takedown), a demo account.
4. Firebase: add an iOS app with the same id, upload the APNs key; send Claude the app id.
5. Build and upload from a Mac or a CI macOS runner with signing set up.

## Before either store accepts it
- Copyright blockers (docs/COPYRIGHT_LAUNCH_AUDIT.md): Saheeh English, recitation audio permission, art/audio origins.
- Contact address in Terms and Privacy (OWNER_ACTIONS 18) and a lawyer's review.
- Update `docs/STORE_LISTING.md` data-safety answers: Firebase Analytics/Crashlytics, hosted AI (Hadi/Wasia), voice relay, community, children's nicknames and progress.
- Native Firebase config: builds read `FIREBASE_*` dart-defines. Store builds need the Android and iOS app ids from the steps above.
