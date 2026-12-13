# Ar-Rayaan Voice Relay

One small service, the same vault pattern as `services/vault`: it holds the
ElevenLabs key server-side and speaks for Hadi (a smooth man's voice) and
Wasia (a soft-spoken woman's voice), naturally and in many languages.

## Why a relay
A website's JavaScript cannot hold a paid TTS key (every visitor would see it).
The relay keeps it secret and speaks on the app's behalf.

## Deploy (Render, free or starter tier)
1. dashboard.render.com, New, Web Service, the `ar-rayaan` repo
2. Root directory `services/voice`
   · Build: `pip install -r requirements.txt`
   · Start: `gunicorn app:app --workers 2 --threads 4`
3. Environment (set by the owner in Render, never in git):
   · `ELEVENLABS_API_KEY` = your ElevenLabs key (required; unset = 503)
   · `TTS_ORIGIN` = `https://ar-rayaan.onrender.com`
   · `HADI_VOICE_ID`, `WASIA_VOICE_ID` = optional ElevenLabs voice ids
     (defaults: George for Hadi, Sarah for Wasia)
   · `RATE_PER_MINUTE` = optional, default 20 per address
4. Check `https://<relay>.onrender.com/health` answers `{"ok":true,"ready":true}`.
5. Build flag for the app: `--dart-define=AR_VOICE_URL=https://<relay>.onrender.com`
   (in `.github/workflows/build-web.yml`; empty means the feature is off).
6. Allow the relay host in the site's Content-Security-Policy header
   (`connect-src` and `media-src`) in the Render dashboard, or the browser
   blocks it.

## Voice roles (FOUNDER LAW, fixed, not user-selectable)
- HADI = male voice (the guide)
- WASIA = female voice (the teacher)
`POST /speak {"role": "hadi" | "wasia", "text": "...", "lang": "en"}` returns
`audio/mpeg`. The role picks the voice; there is no setting to swap them.

## What the app sends, and what it never sends
- Only Hadi's and Wasia's own words to be read aloud, up to 1000 characters
  at a time. Never a child's name, profile, progress or anything a child typed.
  The app does not use the relay for the Wasia conversation thread or the
  Family Wing.
- Never Qur'an. Any text with Arabic script is read by the device voice, as
  before: no AI-generated voice for Qur'an.
- No logs of the text or the key. The service keeps a short in-memory cache of
  identical requests (about 15 minutes) and no files.

## Safety limits
CORS is limited to `TTS_ORIGIN`; 1000 characters per request; per-address rate
limit; 25 second timeout; the provider's error text is never passed on.

## Tests
`pip install -r requirements.txt pytest && pytest services/voice` (ElevenLabs is
mocked: no key, no network).

A recorded human narrator (the ceiling, a real voice artist, every lesson, every
tongue) is a content project to commission when the community funds it.
