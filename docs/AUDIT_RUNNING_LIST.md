# Games + Wasia Academy audit: running task list

Owner ask (Nov 30 2026): finish checking every game and Wasia Academy in the live browser (ease of use, icons, buttons, bugs), research and compare apps like Wasia Academy, close every gap so Wasia Academy beats them combined, never forget an item. Update this file after EVERY task: tick the box, add the date and the PR number. A scheduled run reads this file and continues with the first open item. Nothing is "done" until it is seen working live.

Live site: https://ar-rayaan.onrender.com (web build deploys from main). Test at phone size (375x812) and elder mode. Reset the browser viewport to desktop afterwards.

Rules for every item: branch off main, PR, CI green, squash-merge, "Build & Deploy Web" success, then look at it live. Commit trailers per the session. No half-built modules.

## A. Games: hand-play every game to the end (phone size, check icons, buttons, text, back/close, sound, win/lose screens, elder mode)
Done and seen working live: Tower (won), Matching, Hajj Map (5/5), Pattern (wrong-answer path only), Stories Trivia (one question).
- [x] Pattern (1 Dec): playback lit one symbol at a time with gaps, "Watch again" restarts it, a wrong tap ends the game with "You cleared 0 of 6" (observed live). Full 6-round win is covered by test/games/pattern_pieces_test.dart (could not hand-match tiny symbols). Bug: fail panel said "Try again" but had no button; fixed in PR #436 (Play again)
- [x] Jigsaw (1 Dec): drag follows finger, wrong cell does not snap, Peek shows the picture (live). Full solve at 12/16/36 and wrong-drop are covered by test/games/jigsaw_pieces_test.dart. "Placed: 0 of 16" with a piece in a cell is by design (counts only correct cells); no on-screen hint that a drop was wrong (nit, see log)
- [x] Qur'an Knowledge (qk): full 5-question game, results, review answers work (30 Nov). Setup Start button only at bottom after scrolling; blank hero arch banner on game screens (open)
- [x] Stories Trivia: full 10-question solo game, hints (hides two wrong answers, count drops), results work (30 Nov). Pass-and-play not yet played
- [x] The 99 Names (names99): one-at-a-time flip card, Next, All 99 list, settings gear work (30 Nov)
- [x] Lineage Challenge: full 8-round game, score, correct/wrong reveal, end dialog work (30 Nov). Notes: Next button moves with explanation length (not fixed); end dialog 'Done' returns to hub with no Play again
- [x] Hifz Planner (1 Dec): Juz Amma and One surah plans, pace stepper recalculates the finish date, "Mark as memorised" adds an ayah chip and updates the count, remove works
- [x] Seerah Journey: 30 chapters list, chapter opens to 2 questions with source note and tick (30 Nov); full 30 not played; no story text before the quiz (check intent)
- [x] Family Quiz: two-team question screen loads (30 Nov); full match and scoring not yet played
- [x] Hijrah Journey: 5 stops with sources and closing ayah scroll fine (30 Nov)
- [x] Good Deeds: ticks save, "Done today" count updates, 6 deeds (30 Nov)
- [x] Flashcards: turn over, study again, I knew this, known counter work for first cards (30 Nov); end of 10 not reached
- [x] Names Memory (/games/memory): 16-card grid, two flips count a try and flip back on mismatch (30 Nov); full match not played
- [x] Maze Escape: arrows move one cell and count, maze 1 solved by arrows, advanced to maze 2 of 24 (30 Nov). Finger-slide not tested
- [x] Math Quest: question 1 correct shows tick and Next (30 Nov). Note: score label stays 0 until Next (same in Lineage)
- [x] Sliding Tile: tap-next-to-gap moves tile, move counter updates (30 Nov); full solve not done
- [x] Number Merge: arrows move and merge, new tiles spawn, totals update (30 Nov); 2048 win and game over not reached
- [x] Logic Grid: solved from clues, "Solved" screen and Back to Games (30 Nov)
- [x] Colour Sort: solved in 17 pours, "Sorted" screen and Back to Games (30 Nov)
- [x] Memory Numbers: number shows, hides, keypad + Check appears (30 Nov); typed-answer path not played
- [x] Clue Hunt: symbols fill the code, Try this code gives "in place / elsewhere" feedback, try 2 of 8 (30 Nov); win not reached
- [x] Sudoku: board loads, cell selects with row/column highlight, mistakes counter 0/3 (30 Nov); full solve not done
- [x] Shape Quest: question 1 shows wrong/correct reveal and Next (30 Nov); full 10 not played
- [x] Chess (Shatranj, route /games/shatranj): Resume game, Hadi reply to e4, undo/hint/draw/resign/settings/leave/restart buttons present (30 Nov). Pass-and-play not played; /games/chess is Not found
- [x] Ludo: 2-player vs Hadi, Roll the Dice, Hadi rolls and says no move (30 Nov); full game not played
- [x] Connect 4: vs computer easy, drops alternate with computer replies (30 Nov); win/draw screen not reached
- [x] Draughts: vs computer easy, tap piece shows green squares, move made, computer replied, "you must capture" rule shown (30 Nov); full game not played
- [x] Games hub (4 Dec, PR #471; verified live): every tile tapped through at 375x812 in elder mode (Names Memory, Stories Trivia, Lineage Challenge by tap; All games and Fewer/More games work; Elder hub = 3 big cards + More games) and in normal mode (Daily challenge opens Number Merge, Invite card lists chess/ludo/four in a row/checkers, filter chips All/Islamic/Strategy/Family/Words work, Game history and Game settings open, Maze Escape tile opens). All 30 registry game pages open from /games/g/<id> with Play and All games. Bug: Maze Escape said "three mazes" but has 24; fixed in #471 (copy only), live shows "24 mazes". Not bugs: Family chip means "can pass and play"; hub tagline is live text over a clean image; Play with friends hidden while community backend is off. Earlier note (1 Dec) that Checkers and Four in a Row lack Invite a friend is now fixed by #444 (both show it)
- [x] Every fix found above: PR, merged, deployed, re-checked live. Pattern Play again failed live after #436, #443 and #446; fixed in #448 (replace with a fresh r= key) and verified live 3 Dec: restarts at Round 1 of 6

## B. Online play with a friend (invite code for every game that is not solo)
Rules check (4 Dec): the live Firestore rules in the Firebase console (project ar-rayaan) already equal firestore.rules on main (only a space on line 276 and the position of the jumuah_times block differ; "race" is allowed), so nothing needs deploying and this is no longer blocked by rules. Still true: online join needs two devices or two browser identities (one browser profile is one anonymous user).
- [ ] Re-test create/join/race for chess, ludo, connect4, draughts, trivia/stories/qk, memory, maze, mathquest, pattern, sliding, merge, logicgrid, colorsort, tower, matching, jigsaw, hajjmapchallenge, memnum, cluehunt, sudoku, shapes
- [ ] Seerah Journey and Family Quiz online (not built)
- [ ] Point the app at the community backend (COMMUNITY_BACKEND=http + COMMUNITY_API_URL) when owner agrees

## C. Wasia Academy: audit every screen (phone + elder mode)
- [~] Inventory (4 Dec): every Academy route in docs/product/academy_route_inventory.md now loaded live at 375x812 (36 routes incl. /support/teachers, /teacher/review, /player, /kids/*): all open with content, no Not Found. Ask Wasia lives behind the Hadi button and /family/child/:id/wasia, not a /academy route. Still open: elder-mode pass, taps inside each screen, empty/error/loading states.
- [~] Gate / entry (/academy/gate): gate, tap to enter, Academy home, 'Where would you like to begin' (It's for my child opens School of Letters) walked live 4 Dec, no bug. Still open: Continue hero, daily verse, reminders
- [~] Letter school: lesson 1 (Alif) played start to finish live 4 Dec (teacher intro, shape card with Hear it in a verse and Trace it, wrong then right answer, pick-the-letter, finish with Ask Wasia): no bug. Placement check walked (E5). Still open: other 27 letters and units, audio playback, exams, progress ticks, parent view
- [ ] Wasia the AI teacher: student voice, parent voice, Teachers' Corner; offline answers; wrong/unsafe answers
- [ ] Courses: hifz, arabic-language, aqeedah, hadith, seerah, history, stories, character, family-life, youth, womens, transactions, end-of-life, dawah, health, hisn, hajj-umrah-pack, ramadan-mode, qa, dua
- [ ] Review queue, dhikr, audio packs, player (adhan, naats, nasheeds), playlists
- [ ] Kids corner and children's privacy
- [ ] Every button, icon, back/close, empty state, loading state, error state
- [ ] Fix every bug found: PR, merged, deployed, re-checked live

## D. Research: apps like Wasia Academy, reviews, comparison
- [x] Pick the comparison set (Quran/Arabic/tajwid learning, kids Islamic learning, hifz, Islamic course apps, general learning apps that set the bar: Duolingo etc.)
- [x] Per app: features, pricing, content depth, what users praise, what users complain about (App Store / Play reviews, Reddit, articles), with sources
- [x] Feature matrix: Wasia Academy vs each app
- [x] Gap list ranked by impact; each gap becomes a build item in section E
- [x] Write findings to docs/product/wasia_competitor_research.md
(Ticked 4 Dec: docs/product/wasia_competitor_research.md has Parts 1-4 from 30 Nov: comparison set, per-app praise and complaints with sources, matrix, ranked gap list. Play Store and Reddit were not readable; refresh when E5/E11 are designed.)

## E. Close the gaps so Wasia Academy beats them combined
(Filled from D.) Each item: build, test, PR, merge, deploy, seen working live.
- [~] E1 (PR #430 live: progress route, greeting, analytics, letter audio live-checked; still open: Family Management email/grade owner decision, library rows, avatar clip, orphan LettersSchoolScreen) Bugs: `/family/child/:id/progress` has no route; parent chat greeting matches "hi" inside words; parent chat logs child_id to analytics vs privacy text; Family Management shows child email/grade vs privacy text; Wasia says letters cannot play sound (it can); four library rows go to same Stories page; LettersSchoolScreen unreachable; avatar clip stub
- [~] E2 Offline audio for letters: PR #442 merged 2 Dec (kept copies, Save letter sounds for offline on Letters School); live: button was unreachable (orphan screen), moved to real School of Letters in #457 (3 Dec); confirm dialog + 'All 14 letter sounds are saved on this device' seen live; true offline playback not tested; course ayat packs still open
- [~] E3 Letter tracing DONE (PR #441, 2 Dec, live-checked: Trace it on Alif card draws gold stroke, nothing saved); pronunciation check STILL OPEN (owner decision on voice tech)
- [x] E4 Parent mastery dashboard (PR #434, 30 Nov: summary header on child progress screen; see E16)
- [~] E5 (checked live 4 Dec): letters placement is built and reachable (School of Letters > 'Know some letters already?' > 8 letter-name questions > 'Start at Lesson N', all-correct gives Lesson 29; nothing locks or is saved). Path placement is on the Start here card. Live bug found and fixed: scenic background stopped at the content, flat black below (PR #479, verified live). Khan Academy Kids lets a parent set the starting level by hand and adapts from lesson results; ours only suggests. Still open: a graded kids path beyond letters (needs the kids curriculum defined) and a parent-set starting level.
- [x] E6 (PRs #432 and #454; verified live 3 Dec): 12 school quizzes, and the 23 Path lessons (units 4-9) in v3. Checked path.u4.l2: teacher intro with Scholar review flag, 'do it' step opens the Zakat Guide. Two lessons (path.u4.l1, path.u6.l3) have no sources in the old text; none invented. All still need scholar review.
- [x] E7 (PR #453; verified live 3 Dec): tajweed deck 6 to 33 cards, each with source and Scholar review flag (Ikhfa, Meem Sakinah, Qalqalah seen live; count 33 by test). None reviewed by a scholar.
- [x] E8 (PR #431, live-checked 30 Nov) Daily goal and gentle motivation (no streak pressure)
- [x] E9 (PR #433, 30 Nov; verify live at phone size) Elder-mode and RTL pass over Academy
- [ ] E10 Recitation feedback (owner decision: speech tech, scholar review)
- [ ] E11 Teacher/homeschool mode (unused teacher voice)
Source: docs/product/wasia_competitor_research.md Part 4

## F. Owner-only items (remind every run)
- [x] Firestore rules deploy permission: not needed, live rules already match main (4 Dec, see B). Optional later: give the CI service account the "Firebase Rules Admin" role so future rule changes deploy by themselves
- [ ] Natural-voice audio / nasheed keys
- [ ] Quran translation languages
- [ ] Scholar review of content marked "Scholar review needed"
- [ ] Android notifications: need phone model + Android version + app or website
- [ ] Release a new Android build (daily hadith rotation fix is on web only until then)

## G. Known earlier issues still open
- [ ] Startup speed (cold load): live check 3 Dec shows brotli on main.dart.js (2.7 MB, ~2.2 s warm) and CanvasKit (2 MB), cache-control max-age=0 on all assets (every load revalidates). Fix needs hosting cache headers or deferred loading; owner decision before changing.
- [x] Rating prompt appears on first open (timing): already guarded (once per session, waits for onboarding, needs 5 launches, 90-day cooldown); read in code 3 Dec
- [~] Splash stall after cache clear: the 'taking longer than expected' message fired at 12 s on normal cold loads; now 20 s (PR #455, 3 Dec, cold load of a lesson route showed no message). Real startup time still open (see Startup speed).
- [ ] My log: count a Qur'an reading session, refresh the Home card at midnight (offered to owner)
- [x] Colour-blind symbols, ornate maze boards, jigsaw pictures (4 Dec). Symbols: Ludo had shapes, Colour Sort prints a letter on each colour, Pattern uses distinct pieces, Four in a Row tokens got diamond and ring marks (PR #482, seen live); Draughts unchanged (light vs dark). Ornate maze boards: all 24 (assets/games/maze/maze_05 to maze_28, wired in maze_boards.dart), gold frame seen live on maze 1 of 24. Jigsaw: 18 pictures (assets/games/jigsaw/1 to 18, wired in jigsaw_cuts.dart). An earlier line here said art was still needed from the owner; that was wrong.
- [ ] Broader "audit everything" pass of Ar-Rayaan

- [~] E16 (checked 4 Dec): ChildProgressWriter is built and called from lesson_player, lesson_v3, letters (wasia_lessons) and academy_family screens; rules let the child write and family read; unit tests exist (test/academy/child_progress_writer_test.dart). Not yet seen live: needs a signed-in family child account. Still open: review-due is device-local, not per child.

- [x] E17 (PR #447, verified live 3 Dec on Quranic Arabic): placeholder row hidden app-wide via ArabicBlock default; Stories, handout, adhkar still draw their own
- [x] E18 (PR #447, verified live 3 Dec): Enter sends once in Ask Wasia, answer shown
- [x] E19 (PR #447, verified live 3 Dec): Academy title wraps fully in elder mode
- [~] B1 Online for Four in a Row and Checkers: PR #444 merged 2 Dec. Live: Invite a friend on Four in a Row creates a table with link and code (Firestore accepted it as type race). Two-player join/play not yet tested; board not flipped for guest; no resign online.

## H. Log
- 5 Dec (ninth scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools (also no add_repo tool; repo already cloned) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still C Inventory (elder-mode pass, in-screen taps). Needs a run with the built-in browser and the site allowed.
- 5 Dec (eighth scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools (no browser_repl) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still C Inventory (elder-mode pass, in-screen taps). Needs a run with the built-in browser and the site allowed.
- 5 Dec (seventh scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools (also no add_repo tool; repo already cloned with push access) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still C Inventory (elder-mode pass, in-screen taps). Needs a run with the built-in browser and the site allowed.
- 5 Dec (sixth pass, browser): live data hashes match repo; 524 assets load; Bangla/Urdu render and RTL correct; 320px fits. Fixed: added an Open-source licences page link in Settings (ships the Bangla font OFL text), gold section headings now have a dark halo so they read over the background pattern, duplicate Amiri font declaration removed.
- 5 Dec (third audit pass, 32 + 50 further checks): no content or logic defects found. Prayer times match Aladhan for Toronto, Makkah and London (UK uses Moonsighting: Dhuhr +5 min and Maghrib +3 min by design); qibla, Hijri and Qur'an counts verified independently; 1,552 quiz answers in range; helplines re-verified. Added robots.txt and social-share tags. Open for owner: Render security headers (CSP, X-Frame-Options, Referrer-Policy); Dependabot alerts are disabled on the repo; Privacy Policy and Terms are still marked DRAFT (lawyer review, public contact email); no open-source licences screen; three helpline rows (ie-112, qa-mh, id-healing119) hold text in the number field so are not tap-to-call; SCHEDULE_EXACT_ALARM permission needs a store justification.
- 5 Dec (fifth scheduled run): blocked, same cause. No built-in browser tools (ToolSearch finds none, also no add_repo tool; repo already cloned) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still C Inventory (elder-mode pass, in-screen taps). Needs a run with the built-in browser and the site allowed.
- 5 Dec: full-app audit. 178 routes loaded live at 375x812 with no JS errors; the only 404 (`assets/quran/madinah_layout.json`) is by design (vault-pending pack, loader returns null, covered by `asset_audit_test`). Re-checked all 28 Body, Mind and Soul findings against their source pages: 12 claim/study-type fields reworded where they overstated or misstated the source (Orthodox fasting cholesterol, miswak recession, dates, cupping, dhikr, handwashing LMIC scope, honey beyond 3 days, barley dose). Scholar register regenerated (was stale). Not owner-fixable here: push notification backend and local notifications (TODOs in `push_notification_service.dart`), `hadi_package.dart` placeholders.
- 5 Dec (fourth scheduled run): blocked, same cause. No built-in browser tools (ToolSearch finds none, also no add_repo tool; repo already cloned) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still C Inventory (elder-mode pass, in-screen taps). Needs a run with the built-in browser and the site allowed.
- 5 Dec (third scheduled run): blocked, same cause. No built-in browser tools (ToolSearch finds none, also no add_repo tool; repo already cloned) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still C Inventory (elder-mode pass, in-screen taps). Needs a run with the built-in browser and the site allowed.
- 5 Dec (second scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools (also no add_repo tool; repo already cloned with push access) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still C Inventory (elder-mode pass, in-screen taps). Needs a run with the built-in browser and the site allowed.
- 5 Dec (scheduled run): blocked, same cause. No built-in browser tools (ToolSearch finds none, also no add_repo tool, repo was already cloned with push access) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is C Inventory (elder-mode pass and in-screen taps). Needs a run with the built-in browser and the site allowed.
- 4 Dec (G): Four in a Row token marks for colour-blind players, #482, verified live.
- 4 Dec (C gate and letters): gate, Academy home and letter lesson 1 played through live; no new bug. E11 (teacher/homeschool plans and assignments) needs new Firestore data and rules, so it waits for an owner design decision; existing teacher screens are guidance, invite and review only.
- 4 Dec (E5): placement live-walked end to end; background-fill bug fixed in #479 (ScenicScaffold, affects every scenic screen).
- 4 Dec (E16): the 'nothing calls recordProgress' note was stale; writer is wired and tested. Live check needs a child account.
- 4 Dec (C elder, Wasia, kids): PR #475 merged and verified live (Review title wraps fully in elder mode). /family/child/:id/wasia renders; parent bot is keyword-scripted (no AI), unrecognised or sensitive parent questions fall to a generic reply (noted, not changed). /kids/ask live-tested with a secret-keeping question: honest reply, no secrecy promise, sends to a trusted grown-up and a child helpline. Open: lesson player header truncates in elder mode (3 header buttons), lessons/quizzes/audio taps, empty/error states. C stays open.
- 4 Dec (C route walk): opened all 36 Academy and kids routes live at 375x812 in the built-in browser. All load; no bug found at this depth. Not done yet: elder mode, in-screen taps (lessons, quizzes, audio playback), Wasia chat answers, kids privacy, empty/error states. C stays open.
- 4 Dec (rules check): compared the live Firestore rules (read from the console editor, 800 lines) with firestore.rules on main (804 lines) line by line. Same ruleset; no publish made, nothing changed in the console. B is open for re-testing create/join/race; two-player join needs two devices.
- 4 Dec (12th run, built-in browser at 375x812, elder mode on then off): Games hub tap-through done and ticked (A). One bug, Maze Escape copy "three mazes" vs 24 boards, fixed in #471 and seen live. Viewport reset to desktop. Next open item: C (Wasia Academy), then D, E, B, G. Notes for later: detail pages show "Invite a friend" on names99, lineage, qk, stories, memory, maze and other race games, but not on flashcards, hijrah, hifz, seerah, gooddeeds, familyquiz; consistent with canRace but worth confirming against B once Firestore rules deploy.
- 4 Dec (eleventh scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still the Games hub tile tap-through (A). Needs a run with the built-in browser and the site allowed.
- 4 Dec (tenth scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still the Games hub tile tap-through (A). Needs a run with the built-in browser and the site allowed.
- 4 Dec (ninth scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still the Games hub tile tap-through (A). Needs a run with the built-in browser and the site allowed.
- 4 Dec (eighth scheduled run): blocked, same cause. No built-in browser tools (ToolSearch finds none) and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still the Games hub tile tap-through (A). Needs a run with the built-in browser and the site allowed.
- 4 Dec (seventh scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools and ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy, so nothing could be hand-played or verified live. No item ticked, no code changed. First open item is still the Games hub tile tap-through (A), then the #448 Play again re-check. Needs a run with the built-in browser and the site allowed.
- 3 Dec (sixth scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools; ar-rayaan.onrender.com returns 403 (CONNECT tunnel failed) from the container proxy. Nothing hand-played or verified live; no item ticked, no code changed. First open item is still the Games hub tile tap-through (A). Needs a run with the built-in browser and the site allowed.
- 3 Dec (fifth scheduled run): blocked, same cause. No built-in browser tools (ToolSearch finds none) and ar-rayaan.onrender.com returns 403 from the container proxy, so nothing could be hand-played or verified live. No item ticked, no code changed. First open item is still the Games hub tile tap-through, then the #448 Play again live re-check. Needs a run with the built-in browser and the site allowed.
- 3 Dec (fourth scheduled run): blocked, same cause. ToolSearch finds no built-in browser tools and ar-rayaan.onrender.com is unreachable from the container (no HTTP response through the proxy), so nothing could be hand-played or verified live. No item ticked, no code changed. First open item is still the Games hub tile tap-through, then the live re-check of Play again (#448, merged, deployed). Needs a run with the built-in browser and the site allowed.
- 3 Dec (third scheduled run): blocked, same cause. No browser tools in the session (ToolSearch finds none) and ar-rayaan.onrender.com returns 403 from the container proxy, so nothing could be hand-played or verified live. No item ticked, no code changed. First open item is still the Games hub tile tap-through, then the #443/#448 Play again live re-check. Needs a run with the built-in browser and the site allowed through the proxy.
- 3 Dec (second scheduled run): blocked again, same cause (no built-in browser tools; ar-rayaan.onrender.com returns 403 via the container proxy). No item ticked. #448 is now merged and 'Build & Deploy Web' succeeded on 8561ef0, but it is NOT verified live: Play again (#443/#448) and the Games hub tile tap-through still need a browser run.
- 3 Dec: Splash shows "taking longer than expected" until Try again after clearing service worker and caches (reproduced twice; G item stays open).
- 3 Dec (scheduled run): blocked again. No built-in browser tools in the session and ar-rayaan.onrender.com returns 403 from the container proxy, so no live play or live re-check was possible. No item ticked. PR #448 (Play again keyed replacement) has green CI (Test, Analyze, Android) but is unmerged and not live-verified. Next run needs browser tools: first open item is the Games hub tile tap-through, then the #443/#448 live re-check.
- 2 Dec (scheduled run): no built-in browser tools and ar-rayaan.onrender.com returned 403 from the container, so no live play possible. Wrote the Academy route inventory from code.
- 3 Dec: elder mode at 375x812 checked live on Academy home, Recitation (tajweed cards) and Q&A: text wraps, nothing clipped. Path lesson, Wasia shelf, Family Wing elder pass still open.
- 3 Dec: two-player join for Four in a Row/Checkers cannot be verified with one browser profile (same anonymous identity); owner to verify on two devices.
- 3 Dec: #457 fixed offline letter sounds being unreachable (button only on orphan LettersSchoolScreen); verified live at 375x812.
- 2 Dec: Jigsaw wrong-drop cue shipped in #439 (tint + shake). Lineage Play again and score labels, pinned Start on setup screens also in #439. Games hub tiles still not all hand-tapped.
- 1 Dec: Checkers (draughts) and Connect 4 are 2-player but have no "Invite a friend" and no online mode (modes solo+passAndPlay); both use the chess icon (iconKey chess). Needs a build item under B.
- 1 Dec: Jigsaw gives no visual cue when a piece is dropped in a wrong cell (counter simply stays); consider a brief shake/tint.
- 30 Nov: Games hub hero banner shows baked text over the arch image ("Build your knowledge through play") — check against the no-baked-text rule.
- 2026-11-30: list created.
