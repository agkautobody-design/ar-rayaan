# Adding a book to the Library

The Library (Menu > Books to download) lists the books in `web/library/catalogue.json`. Each book is a folder `web/library/<id>/` holding `book.json` (the pages) and the pictures. People download the whole folder, read it page by page with the pictures, keep it, and delete it. Adding a book needs no app update: deploy the files.

## Before a book goes in (all of these, no exceptions)

0. **Islamic content only (owner decision, 7 Dec 2026).** Every book teaches Islam or tells stories that carry Islamic teaching, character, history or practice. They need not be Qur'anic. Folk tales and literature that are merely from Muslim lands (Arabian Nights, Gulistan, Rumi, science fiction by Muslim authors) are not listed. `meta.json` must have `islamicBasis`: one line on what Islamic content the book carries. The importer and a test refuse a book without it. Only the how-to guide (category `guide`) is exempt.

1. **Licence read at the source.** Open the page that states the licence or the publisher's written permission. Write the licence name, the address, today's date and the credit line the rights holder asks for into `meta.json`. A book with no recorded licence is refused by the importer and by a test.
2. **Pictures are covered too.** Check the pictures' licence separately from the text (a public-domain text can carry a copyrighted illustrator).
3. **Scholar review.** A book keeps the label "Scholar review needed" until a named scholar and an ISO date are written in `reviewedBy` and `reviewedOn`. Never write a name the scholar has not agreed to show. For Gog and Magog, the Day of Judgment and the prophets, the review covers the whole book.
4. **Source is Sunni-mainstream or says what it is.** The author and tradition are shown on the book. Do not list a book whose position the owner has not accepted.

## Steps

1. Make `docs/library/src/<id>/` with `meta.json`, `pages.txt` and the pictures (see `tool/library/build_book.py` for the format; `docs/library/src/welcome/` is a working example).
2. `python3 tool/library/build_book.py docs/library/src/<id>`. It resizes pictures, writes `web/library/<id>/`, records each file's exact size and updates the catalogue.
3. `flutter test test/library/library_test.dart` checks every listed book: licence recorded, every file present at its exact size, every picture listed and described, no folder left out.
4. Open a PR. After deploy, download the book in the browser, read every page, delete it, download it again.

## Rules the app enforces

- A download is kept only when every file arrives with exactly the listed size (a server error page is never saved as a picture). Any failure keeps nothing.
- A newer `version` in the catalogue shows an Update button on a saved copy.
- Deleting removes every file of the book from the device.
- Book text is never machine-translated by the app; it shows as written.
