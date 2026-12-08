#!/usr/bin/env python3
"""Turns a book source folder into a Library book.

    python3 tool/library/build_book.py docs/library/src/<id>

The source folder holds:
  meta.json   id, title, subtitle, author, category, audience, language,
              summary, cover (a file in the folder), version, licence
              {name, sourceUrl, verifiedOn, credit, notes}, and optionally
              reviewedBy + reviewedOn (only a NAMED scholar and a date).
  pages.txt   the pages, separated by a line that says  ---page---
              inside a page, blank-line separated blocks:
                # A heading
                > A quotation | where it comes from
                ar: Arabic | transliteration | meaning   (all three required)
                img: picture.jpg | what the picture shows
                Anything else is a paragraph.
  *.jpg/png   the pictures used above (and the cover)

It refuses a book with no licence, writes web/library/<id>/ (book.json and
the pictures, resized to at most 1400 px wide and saved as JPEG), and adds or
updates the book in web/library/catalogue.json with each file's exact size.
Nothing is listed that has no licence; a review is recorded only if both a
name and a date are in meta.json.
"""
import json, os, re, sys

try:
    from PIL import Image
except ImportError:
    Image = None

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
OUT = os.path.join(ROOT, 'web', 'library')
CATS = {'prophets', 'history', 'endtimes', 'faith', 'character', 'guide'}
AUD = {'all', '3-6', '7-10', '11-14', 'adult'}
ISO = re.compile(r'^\d{4}-\d{2}-\d{2}$')


def die(msg):
    sys.exit('build_book: ' + msg)


def parse_pages(text):
    pages = []
    for chunk in re.split(r'^---page---\s*$', text, flags=re.M):
        blocks = []
        for raw in re.split(r'\n\s*\n', chunk.strip()):
            raw = raw.strip()
            if not raw:
                continue
            if raw.startswith('# '):
                blocks.append({'t': 'h', 'text': raw[2:].strip()})
            elif raw.startswith('> '):
                body, _, ref = raw[2:].partition('|')
                b = {'t': 'quote', 'text': ' '.join(body.split())}
                if ref.strip():
                    b['ref'] = ref.strip()
                blocks.append(b)
            elif raw.startswith('ar:'):
                parts = [x.strip() for x in raw[3:].split('|')]
                if len(parts) != 3 or not all(parts):
                    die('Arabic needs its transliteration and meaning: ar: arabic | transliteration | meaning')
                blocks.append({'t': 'ar', 'text': parts[0], 'tr': parts[1], 'mean': parts[2]})
            elif raw.startswith('img:'):
                f, _, alt = raw[4:].partition('|')
                blocks.append({'t': 'img', 'file': f.strip(), 'alt': alt.strip()})
            else:
                blocks.append({'t': 'p', 'text': ' '.join(raw.split())})
        if blocks:
            pages.append({'blocks': blocks})
    return pages


def jpeg_name(n):
    return os.path.splitext(n)[0] + '.jpg'


def convert(src, dst):
    if Image is None:
        die('Pillow is needed to prepare pictures (pip install pillow)')
    im = Image.open(src)
    if im.mode in ('RGBA', 'LA', 'P'):
        im = im.convert('RGBA')
        bg = Image.new('RGB', im.size, (255, 255, 255))
        bg.paste(im, mask=im.split()[-1])
        im = bg
    else:
        im = im.convert('RGB')
    if im.width > 1400:
        im = im.resize((1400, round(im.height * 1400 / im.width)), Image.LANCZOS)
    im.save(dst, 'JPEG', quality=82, optimize=True)


def main():
    if len(sys.argv) != 2:
        die('usage: build_book.py <source folder>')
    src = os.path.abspath(sys.argv[1])
    meta = json.load(open(os.path.join(src, 'meta.json'), encoding='utf-8'))
    for k in ('id', 'title', 'author', 'category', 'audience', 'summary', 'cover', 'licence'):
        if not meta.get(k):
            die('meta.json is missing "%s"' % k)
    lic = meta['licence']
    for k in ('name', 'sourceUrl', 'verifiedOn'):
        if not lic.get(k):
            die('licence.%s is missing: a book with no recorded licence is never listed' % k)
    if not (lic['sourceUrl'] == 'app' or lic['sourceUrl'].startswith('https://')):
        die('licence.sourceUrl must be https://... or "app"')
    if not ISO.match(lic['verifiedOn']):
        die('licence.verifiedOn must be yyyy-mm-dd')
    if meta['category'] not in CATS:
        die('category must be one of %s' % sorted(CATS))
    if meta['audience'] not in AUD:
        die('audience must be one of %s' % sorted(AUD))
    if meta['category'] != 'guide' and not (meta.get('islamicBasis') or '').strip():
        die('islamicBasis is missing: the Library lists Islamic content only. '
            'Write one line on what Islamic teaching the book carries.')
    if bool(meta.get('reviewedBy')) != bool(meta.get('reviewedOn')):
        die('a review needs both reviewedBy and reviewedOn')
    if meta.get('reviewedOn') and not ISO.match(meta['reviewedOn']):
        die('reviewedOn must be yyyy-mm-dd')

    pages = parse_pages(open(os.path.join(src, 'pages.txt'), encoding='utf-8').read())
    if not pages:
        die('pages.txt has no pages')
    pics = {meta['cover']}
    for p in pages:
        for b in p['blocks']:
            if b['t'] == 'img':
                if not b['alt']:
                    die('picture %s has no description (img: file | description)' % b['file'])
                pics.add(b['file'])
    out = os.path.join(OUT, meta['id'])
    os.makedirs(out, exist_ok=True)
    for old in os.listdir(out):
        os.remove(os.path.join(out, old))
    for p in pages:
        for b in p['blocks']:
            if b['t'] == 'img':
                b['file'] = jpeg_name(b['file'])
    for f in sorted(pics):
        s = os.path.join(src, f)
        if not os.path.isfile(s):
            die('picture %s is not in the source folder' % f)
        convert(s, os.path.join(out, jpeg_name(f)))
    json.dump({'id': meta['id'], 'pages': pages},
              open(os.path.join(out, 'book.json'), 'w', encoding='utf-8'),
              ensure_ascii=False, separators=(',', ':'))
    files = [{'name': n, 'bytes': os.path.getsize(os.path.join(out, n))}
             for n in sorted(os.listdir(out))]
    entry = {
        'id': meta['id'], 'title': meta['title'], 'subtitle': meta.get('subtitle', ''),
        'author': meta['author'], 'category': meta['category'], 'audience': meta['audience'],
        'summary': meta['summary'], 'language': meta.get('language', 'en'),
        'cover': jpeg_name(meta['cover']), 'pages': len(pages),
        'version': int(meta.get('version', 1)), 'files': files, 'licence': lic,
    }
    if meta.get('islamicBasis'):
        entry['islamicBasis'] = meta['islamicBasis']
    if meta.get('reviewedBy'):
        entry['reviewedBy'] = meta['reviewedBy']
        entry['reviewedOn'] = meta['reviewedOn']
    cat_path = os.path.join(OUT, 'catalogue.json')
    cat = json.load(open(cat_path, encoding='utf-8')) if os.path.isfile(cat_path) else {'books': []}
    cat['books'] = [b for b in cat['books'] if b['id'] != entry['id']] + [entry]
    cat['books'].sort(key=lambda b: (b['category'], b['title']))
    json.dump(cat, open(cat_path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    open(cat_path, 'a').write('\n')
    print('built %s: %d pages, %d files, %d bytes' % (
        entry['id'], len(pages), len(files), sum(f['bytes'] for f in files)))


if __name__ == '__main__':
    main()
