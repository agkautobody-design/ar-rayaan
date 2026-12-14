# Copyright and licence audit for public launch

Run 13 Dec 2026. Read-only: the repo's own source register and owner notes
(`docs/DATA_SOURCES.md`, `docs/OWNER_ACTIONS.md`, `docs/content_needed/CLEAR_QURAN_PACK.md`)
plus a few public terms pages. Not legal advice; a lawyer should confirm. Not every asset
file was opened. Re-check before launch: terms pages change.

## Status

| Item | Status | What is needed |
|---|---|---|
| Saheeh International English (in `assets/quran/quran.json`, the "interim" translation) | BLOCKER | Written permission from the publisher, or replace it |
| Qur'an recitation audio (everyayah.com streamed; also downloadable to the device) | BLOCKER, unverified | Written permission, or move to a licensed source; no everyayah.com terms were found |
| Hadith English (Forty Hadith; fawazahmed0 hadith-api editions, which follow sunnah.com) | UNVERIFIED | Confirm the translator's licence, or write own scholar-reviewed English. Sunnah.com API key request still open (OWNER_ACTIONS 3) |
| The Clear Quran | PENDING | Written licence (General Counsel route, organisational API application). Needs: bundling, offline, sharing, search, derived languages, Hadi quoting, attribution wording |
| Tanzil Arabic text | OK with conditions | CC BY 3.0: copy verbatim, never change, keep the copyright notice. Check the licences page carries the exact notice |
| Transliteration (quran-json romaniser) | OK with conditions | CC BY-SA 4.0 share-alike, credit shown; Sunnah.com Hisn page redistribution terms not verified (OWNER_ACTIONS 23) |
| Pictures, 149 story pictures, games art, `ambient.mp3`, `adhan_mecca.mp3` | UNKNOWN ORIGIN | Owner confirms who made or licensed each set (OWNER_ACTIONS 26) |
| Fonts (Amiri, Inter, Playfair, Noto Sans Bengali) | DONE | SIL OFL; notices in the app |
| gold-api.com, currency-api (CC0), jsDelivr, MET Norway (CC BY, credit shown) | DONE | Commercial use allowed; credits shown |
| Word meanings deck, downloadable books | DONE | Hidden / own text until a licence is in place |
| Guides, stories, health pages, Q&A bank text | NOT AUDITED | Mostly app-written; check each item's cited sources |
| AI provider terms for Hadi/Wasia | NOT AUDITED | Check before launch |

## What was found

- Tanzil's own Arabic text licence is CC BY 3.0 (verbatim, notice kept). Its translations, per
  a mirror of Tanzil's terms (opus.nlpl.eu/Tanzil), are for non-commercial purposes only; any
  other use needs permission from the translator or publisher. Saheeh is bundled with no
  permission statement in the repo. Quran Foundation terms forbid bundling their content.
- Audio providers differ: QuranicAudio says no commercial use; Islamic Network says its
  recitations are licensed to it for free non-commercial redistribution; Quran Foundation's
  developer terms allow offline downloads on the user's device, with conditions.
- Share cards carry the Arabic and reference only, no translation.
- Daily-verse, Sakina, static share cards, Qur'an games and Hadi's Qur'an passages carry their
  own fixed Saheeh wording and do NOT follow the translation pack (CLEAR_QURAN_PACK.md): all
  need re-sourcing if Saheeh goes.

## Ways around it

- Translation: switch bundled English to Pickthall (1930, public domain; use the original
  text, not a modern edition) - the code already has the switch (OWNER_ACTIONS 5, option b);
  or fetch modern translations live from a licensed API instead of bundling; or use sources
  whose terms allow unmodified re-publication with credit (QuranEnc; each translation has its
  own terms, check commercial use). Yusuf Ali's later editions are revised and may be in
  copyright; avoid.
- Audio: stream from a provider that gives written terms (Quran Foundation API route); turn
  off on-device download for any reciter without clear permission.
- Hadith: own scholar-reviewed English for the 42 narrations, or the translator's permission.
- Art and sounds: replace anything whose origin cannot be shown.

## Decisions for the owner

1. Ask the Saheeh publisher for written permission, or switch the interim English to Pickthall.
2. Which audio source(s) to use at launch, and permission in writing.
3. Origin of every art and sound set (OWNER_ACTIONS 26).
4. Hadith English source or own wording.
