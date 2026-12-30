#!/usr/bin/env bash
# Phone builds need the same settings as the web build. Accounts turn on only with the phone app's own Firebase app id:
# the web app id does not work on a phone.
set -euo pipefail
target=$1; shift
args=(--dart-define=PUSH_API_URL=https://ar-rayaan-api.onrender.com --dart-define=HADI_AI_URL=https://ar-rayaan-api.onrender.com --dart-define=AR_VOICE_URL=https://ar-rayaan-voice.onrender.com)
if [ -n "${PLACES:-}" ]; then args+=(--dart-define=GOOGLE_PLACES_KEY="$PLACES"); fi
if [ -n "${APPID:-}" ]; then
  args+=(--dart-define=FIREBASE_APP_ID="$APPID"
    --dart-define=FIREBASE_API_KEY=AIzaSyAB4e-12YGNZx4c9mX-3UInAePd-lRTTOY
    --dart-define=FIREBASE_PROJECT_ID=ar-rayaan
    --dart-define=FIREBASE_MESSAGING_SENDER_ID=967867528821
    --dart-define=FIREBASE_AUTH_DOMAIN=ar-rayaan.firebaseapp.com
    --dart-define=FIREBASE_STORAGE_BUCKET=ar-rayaan.firebasestorage.app
  )
else
  echo "::warning::No Firebase app id for this platform: this build has no sign-in, sync or community."
fi
flutter build "$target" "$@" "${args[@]}"
