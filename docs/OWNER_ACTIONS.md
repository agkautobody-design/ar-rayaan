# Ar-Rayaan: things only the owner can do (updated 28 Oct 2026)

Each item says why it matters, the exact steps, and how to confirm it worked.

## 1. Protect the `main` branch (10 minutes)
Why: right now anyone with write access, or a bot, can push straight to `main`, and `main` deploys to the live site.
1. GitHub → agkautobody-design/ar-rayaan → Settings → Branches → Add branch protection rule.
2. Branch name pattern: `main`.
3. Tick: Require a pull request before merging; Require status checks to pass before merging, and add the checks `check` and `android-apk` (they appear after a PR has run); Do not allow force pushes; Do not allow deletions.
4. Save. Confirm: open any PR, the merge button waits for the checks.
Note: the Build & Deploy Web workflow force-replaces the `render` branch. Leave `render` unprotected.
Why this matters more than it looks: the app downloads updated stories, guides, games and so on straight from `main` (raw.githubusercontent.com) the moment they are pushed, before any test has run. The code now limits the damage (feature switches such as `system/module_registry.json` can no longer be changed remotely; a downloaded pack must keep the shape of the shipped one and match the manifest's SHA-256), but the TEXT of a pack is still whatever is on `main`. Branch protection is the control that puts a review and the tests between a change and every user. After protecting it: make the content bots open pull requests instead of pushing, and rotate the token or SSH key they use (the git log shows several bot identities that pushed to `main` directly).

## 2. Publish the Firestore rules (5 minutes). Majlis posting breaks live without this
Why: `firestore.rules` in the repo adds rate limits, reserved names, reports, and (since 22 Oct) locks down the online game rooms and bounds the Majlis reads. They are NOT deployed automatically (there is no `firebase.json`).
Order matters: let this change deploy to the live site FIRST (merge, wait for the green deploy), THEN publish the rules. The new rules need the new app: the old app writes game moves and Majlis queries in a way the new rules refuse.
1. Firebase console → your project → Firestore Database → Rules.
2. Replace the editor contents with the contents of `firestore.rules` from the repo (main branch). Click Publish.
3. Confirm: Rules tab shows today's publish time. The Majlis stays gated in the app until moderation exists, so no user-visible change is expected there.
What changed in the rules, so you know what to test:
- Online games (`game_rooms`), privacy update: a table now holds only anonymous sign-in ids (`host: {uid}`, `guest: {uid}`), never a display name; `expireAt` may be at most 12 hours ahead (the app uses 6); reads and writes are refused once `expireAt` has passed; either player can delete the table (the app deletes it on leave). The old app wrote names, so publish only after the new app is live.
- Online games (`game_rooms`): rooms can be read by code but not listed; the joiner can no longer rewrite moves, turn or result; a table is created with an exact set of fields; only one new numbered move per write; a finished or left table is closed.
- Majlis: threads and posts only under the `courtyard` room; reads must carry a limit (the app sends 50 threads / 200 posts); display names are limited to ASCII letters and digits, space, `. _ ' -`, and Arabic/Urdu letters (so a Cyrillic "а" or an accented letter can not slip past the reserved-name check), and digits that imitate letters ("h4di") are folded before the reserved-name check.
Quick test after publishing: open the live site on two devices, Games → Ludo → "Play a friend online", create a table on one, join with the code on the other, and play a few moves.
Not tested by CI: there is no Firestore emulator in the repo, so the rules were reviewed by reading and by static tests of the file (`test/firestore_rules_hardening_test.dart`), not executed. If you want them executed, say so and I will add the emulator suite.

## 2b. Turn on automatic deletion of old game tables (3 minutes)
Why: tables are never deleted by the app, so the `game_rooms` collection would only grow.
1. Firebase console → Firestore Database → "Time to live" (TTL) → Create policy.
2. Collection group: `game_rooms`. Timestamp field: `expireAt`. Create.
3. Confirm: the policy shows as Serving. Every table now carries `expireAt` (6 hours after creation; the rules cap it at 12). The in-app privacy text says tables are deleted when someone leaves and expire on their own, so this policy is what makes that sentence true for tables abandoned without leaving.

## 2c. Chess and Ludo art: done (26 Oct 2026)
The approved chess pieces, five marble and wood boards with their highlight tiles, and the Ludo board, pawns and dice are in the app (see `docs/product/games_art_pipeline.md`). Nothing is awaited. Optional: if you ever re-export at a higher resolution (boards 2048 x 2048, tiles 256 x 256), send the files; the grey board's "last move" tile (the delivered one was opaque) is drawn in code as a soft silver-gold tint, and Royal marble has no tiles, so it uses a gold glow. Check on a real phone: pieces centred on squares, pawn numbers readable on Ludo, the dice picture.

## 3. Request a Sunnah.com API key (10 minutes)
Why: web-page checks of hadith are rate-limited (HTTP 429). A key lets the checker verify reliably.
1. Open https://github.com/sunnah-com/api/issues/new?template=request-for-api-access.md and put your name in the title, as the template asks. Other questions: https://sunnah.com/contact.
2. When the key arrives, send it to Claude in chat. It goes into the checker only (never into the app or the repo; it will live as a GitHub Actions secret).

## 4. Name the reviewers (the biggest trust item)
Until a person is named, every page says "Scholar review needed". That is the honest state. Needed:
- A named scholar for hadith, stories, prophets, rulings and the "Disputed in the sources" items. A woman scholar for the Women's school.
- A clinician for Sakina (safety plan, crisis wording).
- Native speakers for non-English crisis phrases.
What they review is listed in `docs/story_audit.md` (278 chapters) and the layers files under `assets/stories/layers/`. Open questions waiting for a scholar: which son was sacrificed; Ibrahim's heaven (Bukhari 349 vs 3207); the Musa/Khidr identity; the forbidden tree; whether Dhul-Kifl was a prophet; who Dhul-Qarnayn was; istiwa; how long the Fire lasts; the Mahdi and Isa's prayer leader; zihar; the ruling on neglecting prayer; the Abu Talib link to Ali.
When someone agrees to be named, tell Claude; the label changes only then.
Everything that needs a reviewer is listed in `docs/SCHOLAR_REVIEW_REGISTER.md` (machine copy: `tool/scholar_review/register.json`, rebuilt by `python3 tool/scholar_review/build_register.py`), grouped by area and by reviewer type. Settings > Sources > "What still needs review" shows the counts. A label goes away only when a named reviewer's name and date are added to `kScholarSignoffs` in `lib/app/core/scholar_review.dart`.

## 5. Decide the English translation licence
Saheeh International is bundled with no permission statement in the repo. The Clear Quran is now the app's default English translation by design, but its text is not in the repo: supply the file and the publisher's written authorisation as described in docs/content_needed/CLEAR_QURAN_PACK.md and run one import command. Quran Foundation terms (updated 11 Oct 2026) forbid bundling their content. Options: (a) ask the rights holder for written permission, (b) switch the bundled English to Pickthall (1930, public domain) and fetch modern translations from the Quran Foundation API, (c) accept the risk. The code has a switch ready. Tell Claude which.

## 6. Legal review
A privacy lawyer should review the Terms, Privacy Policy and the children's section (`lib/features/legal/`, `lib/features/academy/domain/children_privacy.dart`). The contact address in both drafts is NOT set: the Terms and the Privacy Policy say "Contact address: not published yet" and the draft banner says a lawyer review and the address are pending. No real address exists anywhere in the repo, so none was invented. Decide the address (for example a mailbox on rhwktech.com), tell Claude, and it replaces `kLegalContactPending` in `lib/features/legal/presentation/legal_screens.dart` and the banner wording. Do this before any store release; stores require a reachable privacy contact. Incorporating RHW Technologies before store launch is recommended (store accounts show your legal name).

## 7. Pick a licensed source for Quranic word meanings
The 300-word deck is hidden because no licence-checked source of meanings and roots is in place. The sources found carry GPL or unstated data terms. Pick one you are allowed to use; Claude wires it in.

## 8. Test on real devices (nothing native has been run on a phone yet)
Android and iPhone: adhan with the app closed and after a reboot; Android 12+ "Alarms and reminders" prompt and its fallback; Android 13+ notification permission; iOS permission and the 64-notification limit; compass calibration and declination; the Android debug APK from the PR Check artifact `ar-rayaan-debug-apk`.

## 9. Run the audio CORS test
The sandbox cannot reach the audio hosts. Run the DevTools snippet and curl commands in `docs/audio_cors.md` from a normal browser on https://ar-rayaan.onrender.com and send Claude the output.

## 10. One decision
Sakina's line "the founder who has stood where you are" was removed (it claimed a personal history). Keep it removed or restore it?

## 11. Turn on Firebase App Check (needs your reCAPTCHA key; about 20 minutes)
Why: the Firebase web key is public by design, and anonymous sign-in is the only gate on Majlis, game rooms and Hadi reports. A script can create unlimited anonymous accounts and flood them. App Check makes Firebase accept requests only from the real app.
This could not be done in code alone: it needs a key only you can create, a new dependency (`firebase_app_check`, which also changes `pubspec.lock`), and a switch in the console. Steps:
1. Google Cloud console → reCAPTCHA Enterprise (or reCAPTCHA v3 in the Firebase App Check page) → create a site key for ar-rayaan.onrender.com.
2. Firebase console → App Check → register the web app with that key. Do NOT enforce yet.
3. Send the site key to Claude (it is public, not a secret). Claude adds `firebase_app_check`, activates it at startup, and opens a pull request.
4. After that is live and the App Check metrics show verified requests, return to App Check and turn on Enforce for Cloud Firestore and Authentication.
Also worth doing at the same time: Firebase console → Authentication → Settings → authorized domains (only your site), and Google Cloud console → Credentials → restrict the browser key to your site's referrers.

## 12. Delete a user's data on the server (needs the Firebase console; 10 minutes)
Why: Firestore does not delete sub-collections when a document is deleted. The app now deletes everything it knows it wrote (the account, each child's exams, lessons and mastery) when someone deletes their account, but the app cannot list sub-collections, so anything a future version adds could be missed. The Majlis forbids deleting posts, so a person's posts and display name stay after they delete their account (the Delete Account screen says so).
1. Firebase console → Extensions → install "Delete User Data" (firebase/delete-user-data).
2. Paths: `users/{UID}`, `families/{UID}` (recursive delete: on).
3. Confirm by deleting a test account and checking Firestore.
Decision for you: do you want people to be able to delete their own Majlis posts? That needs a rule change and a Delete button; it is a prerequisite the Majlis gate text already names.

## 13. Give Claude a YouTube API key so the catalogue can play in the app (10 minutes)
Why: the 202 catalogue tracks only have YouTube search links. The in-app player needs real video IDs, and a wrong ID plays the wrong video. A tool proposes IDs with the channel name; you or Claude check each is the artist's official channel before it is approved.
1. Google Cloud console → create a project → APIs & Services → enable "YouTube Data API v3".
2. Credentials → Create credentials → API key → restrict it to "YouTube Data API v3" only.
3. GitHub → the ar-rayaan repository → Settings → Secrets and variables → Actions → New repository secret named `YOUTUBE_API_KEY`.
4. Tell Claude. Each run searches about 80 tracks (the free daily quota is 10,000 units, 100 per search), so the whole catalogue takes three runs on three days. Proposals land on the branch `data/player-source-candidates`; nothing reaches the app until an ID is approved into `assets/academy/player_sources.json`.

## 14. Limits on "add to my YouTube / Spotify playlist" and "identify a song" (information, no action yet)
- Spotify: apps in development mode serve 5 allow-listed users; lifting that needs a registered business with about 250,000 monthly users. So Ar-Rayaan opens the track in Spotify, where the person taps +. It cannot write to a Spotify playlist for them.
- YouTube: writing to a person's playlist is possible with Google sign-in, but each add costs 50 quota units (about 200 adds a day on the default quota) and needs Google's app verification. Not built.
- Shazam (ShazamKit): Android and iOS only, no web. It needs an Apple Developer account ($99 a year) and an Apple token that must be renewed at least every three months. Not built. An Android-only version is possible later if you want it.

## 15. Have the new Arabic, Bangla and Urdu labels checked by native speakers
Why: the first-run language chooser now translates the tab names, Home titles and the first questions. Every word is a machine-style draft. The list and instructions are in `docs/content_needed/translation_review.md`. Send it to one native speaker per language and pass back the corrections. Until then the Language screen says they are first drafts.

## 16. Make the daily content job run the content check before it commits (5 minutes, in the job's own settings)
Why: the daily story job has twice pushed a broken entry straight to `main` (`mh-community-27` on 23 Oct: object `sources`, no audit row, a duplicate story; `mh-gratitude-28` on 27 Oct: the same faults). The job is not defined in this repository (there is no scheduled workflow here; its commits are authored by `agent <agent@example.com>`), so the repo cannot change what it does. The repo now (a) fails every pull request and every push to `main` that carries a broken story, with the entry named, and (b) holds the checker the job must call.
Where it must go: in whatever runs the daily job (its prompt, script or scheduler), add this as a required step after it edits `assets/stories/modernhadith.json` and BEFORE `git commit`:
```
python3 tool/check_daily_content.py
```
If it exits non-zero (it prints the story id and the reason), the job must drop the new entry (`git checkout -- assets/stories assets/content_version.json`) and stop; it must not edit the checker or the audit file to make it pass. Better still, make the job open a pull request instead of pushing (item 1), so the PR check runs the same gate.
Confirm: the next daily run either adds a story that passes the check, or adds nothing.

## 17. Parent PIN and child mode: what to know, and what you must decide
What changed: the parent check is now a 4 to 6 digit PIN, chosen by the first grown-up who reaches a gate on a device (salted hash, kept on the device only; five wrong tries lock it for five minutes; it stays open for two minutes). A parent can turn on child mode (from Kids Corner or the Family Wing): the app then shows only Kids Corner, the Arabic letters and the stories school, until the PIN is entered.
Caveats to accept or change: (a) a child who reaches a gate before any parent has set a PIN can set one; so set the PIN first on a shared device. (b) Clearing the browser's site data removes the PIN (there is no recovery by e-mail, because nothing about children leaves the device). (c) The Games door is left out of child mode because the game data is owned elsewhere and has not been reviewed for children. (d) The privacy text still needs a lawyer's review for COPPA/PIPEDA wording.

## 18. Contact address (still open)
The Terms and Privacy screens say the contact address is "not published yet". Give Claude one real address (or a form link) to put there; none was invented.
(28 Oct 2026) The Terms, the Privacy Policy, Our Sources and Hadi now name "RHW Technologies" and "Abdul G Khokhar, owner", as you stated. Nothing else was added: no address, e-mail, registration number or incorporation status, because none has been given. This item stays open until you give the contact address. When RHW Technologies is incorporated, tell Claude and the "Who we are" lines (`kLegalWhoWeAre` in `lib/features/legal/presentation/legal_screens.dart`, the Our Sources trust card, and Hadi's maker answer in `tool/hadi_core/spec_00_0_round10.py` and `lib/features/hadi/data/hadi_routing.dart`) can carry the legal name.

## 19. Left as it was, by decision or ownership
Streaks on worship: RESOLVED (Oct 2026), see section 20. The 30-day New Muslim content. Qur'an reader details (the "first time only" banner when the text is already saved, ayah numbers in button names, duplicate bookmark controls), Hadi's offline wording, the lesson result announcement and the Academy streak row label: those code areas belong to other work. Tab order out of step with the screen-reader tree is a Flutter web engine behaviour, not something the app can fix.

## 20. Streaks: RESOLVED (owner ruling, Oct 2026)
Owner's words: "not streaks but users can track, the app can track it for them, congratulate new users or people lacking, but no shaming for not being every day user or someone that doesn't log it in."
What was done: there are no streaks anywhere in the app, for worship or study. The old Streaks screen, the Home streaks card, the "days returned" run, the grace day, the "came back N days" share line and the Sakina "Day N" line are gone. In their place: My log (Menu, Settings, Home card), a private on-device log with plain totals (this week, this month, all time), the last day logged, and a calendar of the days logged; "you have prayed X times this week". Counts never reset because a day was empty; an empty day is neutral empty space. New people are congratulated (first log, first week), people who come back after a week or more are welcomed ("Welcome back, glad you're here"), and people logging rarely get a dismissible "A small step today?". No scolding, no loss counters, no push notifications, no points, no leaderboards. Details: docs/product/return_loop.md.
Still open for you: (a) sharing. You have not ruled on sharing of worship acts. Until you do, only study milestones can be shared (a finished lesson or course); sharing from adhkar and Qur'an reading was removed, and no counts or gaps are offered for sharing. (b) The private log is still opt-in (off until switched on), as before. Say if you want it on by default.

## 21. Zakat live prices by region: confirm three things in a browser (5 minutes)
What changed: the Zakat calculator now picks the currency from the saved prayer-times city or the phone's region, fetches gold and silver in US dollars from gold-api.com, and changes them into that currency with the daily rate from the open currency-api dataset (jsDelivr, with Cloudflare Pages as the second address). Terms notes and attribution: `docs/DATA_SOURCES.md` and the Our Sources screen.
The build environment could not open these pages directly (its network refuses them), so their terms were read through a page summariser. Please confirm, once:
1. https://gold-api.com/terms: free use in a mobile or web app is allowed (Section 9), and nothing requires a key or a credit line. If it now asks for a key, tell Claude: the app will keep working from the daily feed meanwhile.
2. https://github.com/fawazahmed0/exchange-api: the LICENSE file (listed as CC0-1.0) and that the feed lists gold and silver. From any computer: `curl -s https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies/xau.json | head -c 300` should show `"xau": {` and a `"cad"` value. If it does not, the daily fallback for gold and silver does not work; the main path (gold-api.com plus `usd.json`) is unaffected.
3. Optional: gold-api.com's docs do not say which currency `price` is in; the app treats it as US dollars and refuses implausible numbers. A quick look at `https://api.gold-api.com/price/XAU` in a browser confirms it (gold is about 2,000 to 5,000 dollars an ounce).

## 22. Have the Arabic, Urdu and Bangla screens and support replies read by native speakers
Why: pass D extended Arabic, Urdu and Bangla from the menu and Home to Prayer Times, Qibla, the Hadi screen, the Qur\u2019an screen labels, Faith, Family, You, Settings, Support & wellbeing, Our Sources, the Need help now sheet, the share footer, Elder Care and the seven crisis cards. All of it is machine-drafted. Every ar/ur/bn string is listed in `docs/SCHOLAR_REVIEW_REGISTER.md` (items `lang.phrases.*` and `lang.crisis.cards-l10n`). The screens that carry support, safety or religious content show a visible "Native-speaker review needed" note; the crisis cards end with the same line, and a reply with no checked wording stays in English with a note in the language.
Who: one native speaker per language; for the crisis cards a native-speaking clinician as well. Send the register items and pass back corrections. Until a speaker has signed a group off, do not remove its on-screen note. No Qur\u2019an, hadith or du\u2019a text and no helpline number is in these tables, so the reviewer is checking wording only.
Not translated on purpose: Qibla method and fiqh paragraphs, school-of-law labels, scripture quotes, subscription text, Hadi\u2019s answers (Hadi understands English only) and the wellbeing tools.
Turkish, Indonesian, Malay and French (7 Dec 2026): only the Body, Mind and Soul screens are translated (`ui_phrases_latin.dart`, 234 rows) and Ask finds topic cards from words in those languages and in Arabic, Urdu and Bangla (`bms_search_terms.dart`). Both are machine drafts: register items `lang.phrases.latin` and `lang.ask-terms`. The rest of the app is still English in those four languages. Ask a native speaker of each to read the rows before you announce the languages.

## 23. Arabic reading support: confirm the Qur'an transliteration licence points (30 minutes, and a scholar)
What changed (28 Oct 2026): every place that shows Arabic now shows the Arabic in Latin letters and the meaning, with two switches in Settings (Show transliteration, Show meaning; both on) and the question "Can you read Arabic?" in the first-run introduction. The Qur'an now has transliteration for all 6,236 ayahs (it had 59). It is made by a program (quran-json, CC BY-SA 4.0) and is labelled "Scholar review needed" on every screen that shows it. Details: `docs/DATA_SOURCES.md` section T1.
Please do:
1. Ask a qualified reader of Arabic to review the Qur'an transliteration, starting with Al-Fatihah, Ayat al-Kursi (2:255) and the last ten surahs. Register item `quran.translit-generated`. Until then the label stays.
2. Open https://github.com/risan/quran-json (LICENSE.txt, README) and confirm CC BY-SA 4.0 and its credit wording is what you accept. Claude read the licence text from a clone of the repository; it could not open the project's website (the build network refuses it).
3. The project says the Kemenag mushaf text carries no copyright (Indonesian regulation PMA 44/2016, Pasal 8(1)). Claude did not read the regulation. If you want it confirmed, a lawyer can check that, and whether Indonesian rules on Qur'an text apply to a romanisation.
4. CC BY-SA is share-alike. The transliteration file is kept separate and credited. A lawyer can confirm that quoting lines of it in a share next to other text is fine. Until you say so, Qur'an shares carry no transliteration (Arabic and reference only); dua and adhkar shares do.
5. tanzil.net could not be opened from the build environment, so Tanzil's own transliteration and translation terms were not re-read. The Tanzil Uthmani text terms (CC BY 3.0, verbatim only) come from quran-json's record of them.

## 24. Community map and Majlis: publish the new rules and make yourself founder (10 minutes, one time)

Why: the app now lets signed-in people add masajid, halal-food places and community events to the Masajid/Tayyib screen. The new collections in `firestore.rules` (`community_places`, `community_events`, `place_reports`, `places_rate`, `founders`, `blocked_accounts`) refuse every write until you publish the rules, and the moderation screen only opens for accounts that have a founder document. The same publish also opens the **Majlis**: the Courtyard (everyone) plus one room per community (country + city/area, chosen on the Majlis screen), with reporting, delete-your-own-posts and founder moderation.

Order matters, as with the Majlis rules: let the app update deploy to the live site FIRST, then publish the rules. (The old app never writes these collections, so nothing breaks if you are late; new submissions simply fail with a polite error until the rules are published.)

1. Publish the rules: Firebase console → project `ar-rayaan` → Firestore Database → Rules → replace everything with the `firestore.rules` from the repo (main) → Publish.
2. Find your account's user id: still in the Firebase console → Authentication → Users → find your sign-in (the account you use in the app) → copy its "User UID".
3. Create your founder document: Firestore Database → Data tab → Start collection → collection id `founders` → Document ID: paste your UID exactly → add one field: name `note`, type string, value `owner` → Save. (The rules only check that the document exists; the field is just a reminder.)
4. Confirm it worked: sign in to the live app with that account, then open `https://ar-rayaan.onrender.com/places-admin` — you should see the moderation lists (empty at first), not the "for the founder" card. On any other account you see the card.
5. Then open the Majlis (Explore → Majlis, or `/majlis`): the room switcher offers the Courtyard, "Set my community" (country + city/area), and the two helper rooms — Ask a Scholar and Ask a Professional. As the founder you also get a delete control on every thread and post, and MAJLIS REPORTS plus VERIFIED HELPERS appear at `/places-admin`.

What you get from then on:
- The Masajid / Tayyib Food screen has a third tab, Events, and an "add" card on every tab. Signed-in users add places and events; each shows immediately with an "unverified" label.
- People confirm a place ("Still correct") or flag it ("Problem"). A place with 3+ flags and more flags than confirms disappears from the public list on its own.
- "Report or correct" on any card (including the OpenStreetMap results) lands in your REPORTS list at `/places-admin`, where you can also hide or remove any place or event, and block an abusive account (blocked accounts can no longer add or vote; hide their existing entries separately).
- Nobody can add anything without a real account (the anonymous sign-in the games use does not count), and one person can submit at most once a minute — the rules enforce both, not just the app.
- The same rules publish also turns on **beta feedback**: Settings → "Send feedback" lets any tester send a problem report straight to your FEEDBACK list at `/places-admin`, with the app's recent error notes attached when they allow it.
- **Majlis**: anyone signed in (even the anonymous sign-in) can post in the Courtyard or in a regional room; names, size limits, server timestamps and a 20-second write gap are enforced by the rules, not just the app. People can report threads and posts; authors can delete their own posts (and their thread while it has only their first post); you can delete anything, and accounts you block can no longer post in the Majlis or submit/vote on the map.

If you ever need to undo a block: the BLOCKED ACCOUNTS list at the bottom of `/places-admin` has an Unblock button.

One honest limit to know: the Majlis delete-your-own works by account id, but display names are free text — two people can share a name. Moderation decisions should go by the account (the uid shown on each entry), not the name.

## 25. Verified helpers: grant the first badges after the rules publish (5 minutes per person)

Why: the Majlis has two helper rooms — **Ask a Scholar** (Islamic questions) and **Ask a Professional** (health, work, family, life struggles). Anyone signed in can ASK in them, but only people you have verified can ANSWER (plus the person who asked, who can reply on their own thread). Verified helpers show a gold badge next to their name: Verified Scholar, Verified Doctor, Verified Counsellor or Verified Professional. The Firestore rules enforce this — the rooms reject answers from anyone without a badge, so publishing the rules (item 24 step 1) is required first.

When a scholar, doctor or professional volunteers:

1. Check they are real (you know them, or you have seen proof of their qualification — this decision is yours; the badge is your name behind theirs).
2. Get their user id: the volunteer signs in to the app once, then you find them in Firebase console → Authentication → Users → copy the "User UID". (If they have posted or reported something, the uid also shows on that entry at `/places-admin`.)
3. Open `https://ar-rayaan.onrender.com/places-admin`, scroll to VERIFIED HELPERS, paste the uid, pick the badge (Scholar / Doctor / Counsellor / Professional) and press Grant badge.
4. Confirm: the helper opens Majlis → Ask a Scholar (or Ask a Professional) → opens a thread — they now see the reply box; everyone else sees a "only verified … can answer" note. Their posts carry the badge automatically.

Revoking is the Revoke button on the same list; it takes effect immediately, and the rules stop accepting their answers from that moment.

Two things to know:
- Helpers are volunteers giving general guidance. The app tells every reader that answers are not a personal fatwa and not medical/legal/financial advice, and the Terms say the same — but choose people you trust, because readers will trust your badge.
- A scholar badge answers only in Ask a Scholar; doctor/counsellor/professional badges answer only in Ask a Professional. You can grant one person two badges by granting twice with different roles (the second replaces the first — so grant the one that fits where they should answer; one account holds one role).


## Publish Firestore rules automatically (one-time, about 5 minutes)

Why: the community mosque list, events, reports and the Majlis refuse reads and writes until the rules in `firestore.rules` are published. This makes every later change to that file publish itself, so you never paste rules again.

1. Firebase console, project `ar-rayaan`, Project settings, Service accounts, Generate new private key. A JSON file downloads.
2. In Google Cloud console (same project), IAM: give that service account the role **Firebase Rules Admin**. (The default firebase-adminsdk account does NOT have it by default: the first run fails with a 403 until the role is granted.)
3. GitHub, repo `ar-rayaan`, Settings, Secrets and variables, Actions, New repository secret. Name: `FIREBASE_SERVICE_ACCOUNT`. Value: the whole JSON file contents.
4. Actions tab, "Deploy Firestore rules", Run workflow. When it is green, the rules are live.

Before you do step 4: publishing replaces every rule in the project with the repo file. The file was reviewed and statically tested but never run against the Firestore emulator. If you want it run first, say so.

The quicker manual way is still Firebase console, Firestore Database, Rules, paste `firestore.rules` from main, Publish.

## 26. Confirm where the pictures, sounds and games art came from (6 Dec 2026 copyright check)

The repository records no source or licence for these files, and the files carry no author or licence tags. Claude cannot work out the rights from the files alone:

- `assets/audio/ambient.mp3` (the splash soundscape).
- `assets/audio/adhan_mecca.mp3`: the code comment says "MIT-licensed Muezzin recording", but the project and licence are not written down. Write the repository name and its licence file here.
- `assets/images/` (backgrounds, splash, avatar, tiles), `assets/story_art/` (149 pictures) and `assets/games/art`, `maze`, `jigsaw`, `ludo`, `pattern`, `rites`: confirm each set was made by you or your designer, or generated for you, or licensed, and write which.

Fonts are covered: Amiri, Inter and Playfair Display are SIL Open Font Licence; their notices are now in the app's licences page together with Noto Sans Bengali.

## 27. Library of downloadable books: supply books with permission, and name a scholar
What changed (7 Dec 2026): Menu > Books to download. People download a book (text and pictures), read it page by page, keep it and delete it, and saved books open offline. The module and the importer are built; the shelf holds only a short guide written for the app, because no real book has a confirmed licence yet. Details: `docs/library/ADDING_BOOKS.md` and `docs/library/BOOK_SOURCES.md`.
Please do:
1. Choose books for the shelves (prophets, history, Gog and Magog and the Last Day, faith, character, and children's books by age) and send Claude the files with the publisher's written permission or the licence page. Nothing is added without a recorded licence.
2. Decide about the Dinet and Racim *Life of Mohammad*: the text is public domain in the USA, the illustrations may be in copyright outside it until 2046.
3. Name a scholar for each book before the "Scholar review needed" label can go (register items `library.books`, `library.licences`).
4. The Library screens are English only; the book titles, text and licence lines are never machine-translated.
