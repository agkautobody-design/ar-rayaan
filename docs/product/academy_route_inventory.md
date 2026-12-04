# Wasia Academy route inventory (from lib/app/router.dart, 2 Dec 2026)

Source: code. Live walk 4 Dec 2026 at 375x812 (built-in browser, normal mode): all routes below load with content, back/close present, no Not Found, no clipped text on first screen. NOT yet done: elder-mode pass over these routes, tapping inside each (lessons, quizzes, audio), and empty/error/loading states.

## Entry
- /academy (AppRoutes.academy), /academy/gate (AppRoutes.academyGate)

## Course screens (20)
/academy/hifz (?surah=N), arabic-language, aqeedah, hadith, seerah, history, stories, character, family-life, youth, womens, transactions, end-of-life, dawah, health, hisn, hajj-umrah-pack, ramadan-mode, qa, dua

## Learning tools
- /academy/letters, /academy/letters/placement, /academy/letters/lesson/:id
- /academy/review, /academy/dhikr, /academy/audio-packs
- /academy/recitation, /academy/quranic-arabic, /academy/understanding
- /academy/family (parent/child), /academy/exam/:id
- /academy/course/:course, /academy/lesson/:course/:unit/:lesson (generic course player)

## Kids
- /kids/surahs, /kids/duas

## Found (4 Dec)
- Teachers' guidance: /support/teachers (loads live; safeguarding guidance, no lesson content)
- Teacher review queue: /teacher/review (loads live; empty state "No pending submissions")
- Nasheed / naat player: /player (loads live; Naat Words, Free downloads, Request a Nasheed, My Additions, My Playlists, 206 plays), /player/words
- Ask Wasia (chat): opened from the "Ask Hadi" button on Academy pages and /family/child/:childId/wasia; not a dedicated /academy route
- Other live-checked routes: /academy/gate, /academy/letters, /academy/letters/placement, /academy/review, /academy/dhikr, /academy/audio-packs, /academy/recitation, /academy/quranic-arabic, /academy/understanding, /academy/family, /academy/hifz, all 15 course schools, /kids/surahs, /kids/duas

## Next
Walk each route live at 375x812 and elder mode; log bugs in AUDIT_RUNNING_LIST.md.
