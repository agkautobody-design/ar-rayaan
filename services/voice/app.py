"""Ar-Rayaan Voice Relay: speaks for Hadi (a man) and Wasia (a woman) in a
natural, soft-spoken voice, through ElevenLabs, with the key held here and
never in any browser.

Endpoints:
  GET  /health   -> {"ok": true, "ready": <bool>}   (ready = key is set)
  POST /speak    -> audio/mpeg
        JSON body: {"role": "hadi" | "wasia", "text": "...", "lang": "en"}

Founder law: Hadi is the man's voice and Wasia the woman's voice. The role
picks the voice; there is no field to swap them.

Env (set in Render, never in git):
  ELEVENLABS_API_KEY   your ElevenLabs key. Unset = /speak answers 503.
  HADI_VOICE_ID        optional ElevenLabs voice id for Hadi (default: Eric)
  WASIA_VOICE_ID       optional ElevenLabs voice id for Wasia (default: Matilda)
  TTS_ORIGIN           the app's origin; other sites are refused
                       (default https://ar-rayaan.onrender.com)
  RATE_PER_MINUTE      requests per minute per address (default 20)
"""
import hashlib
import os
import re
import time
from collections import OrderedDict, defaultdict, deque

import requests
from flask import Flask, Response, jsonify, request

app = Flask(__name__)

ELEVEN_URL = "https://api.elevenlabs.io/v1/text-to-speech/{voice_id}"
OUTPUT_FORMAT = "mp3_44100_128"
MODEL_ID = "eleven_multilingual_v2"

# ElevenLabs premade voices (ids from their default-voices list): Eric is a
# smooth, friendly North American man's voice; Matilda is a warm, soft woman's voice.
DEFAULT_VOICES = {
    "hadi": "cjVigY5qzO86Huf0OWal",
    "wasia": "XrExE9yKIg1WjnnlVkGX",
}

# Tuned for soft, natural, unhurried delivery: a little less stability lets the
# voice breathe and vary like a person; no style exaggeration; a slightly slower
# pace reads as gentle; the speaker boost keeps it clear on a phone.
VOICE_SETTINGS = {
    "hadi": {
        "stability": 0.34,
        "similarity_boost": 0.6,
        "style": 0.18,
        "speed": 0.95,
        "use_speaker_boost": False,
    },
    "wasia": {
        "stability": 0.36,
        "similarity_boost": 0.6,
        "style": 0.2,
        "speed": 0.93,
        "use_speaker_boost": False,
    },
}

MAX_TEXT = 1000
UPSTREAM_TIMEOUT = 25
CACHE_MAX = 64
CACHE_TTL = 15 * 60

_origin = os.environ.get("TTS_ORIGIN", "https://ar-rayaan.onrender.com")
_rate = int(os.environ.get("RATE_PER_MINUTE", "20") or "20")

_cache = OrderedDict()  # key -> (stored_at, bytes)
_hits = defaultdict(deque)  # address -> request times (last minute)


def _key():
    return os.environ.get("ELEVENLABS_API_KEY", "").strip()


def _voice_id(role):
    env = "HADI_VOICE_ID" if role == "hadi" else "WASIA_VOICE_ID"
    return os.environ.get(env, "").strip() or DEFAULT_VOICES[role]


def _address():
    fwd = request.headers.get("X-Forwarded-For", "")
    return (fwd.split(",")[0].strip() if fwd else request.remote_addr) or "?"


def _limited(addr, now=None):
    now = time.time() if now is None else now
    q = _hits[addr]
    while q and now - q[0] > 60:
        q.popleft()
    if len(q) >= _rate:
        return True
    q.append(now)
    # Do not let the table grow without end.
    if len(_hits) > 5000:
        for a in [a for a, d in _hits.items() if not d or now - d[-1] > 60]:
            _hits.pop(a, None)
    return False


def _cache_key(role, text, lang):
    return hashlib.sha256(f"{role}\n{lang}\n{text}".encode("utf-8")).hexdigest()


def _cache_get(k, now=None):
    now = time.time() if now is None else now
    hit = _cache.get(k)
    if not hit:
        return None
    if now - hit[0] > CACHE_TTL:
        _cache.pop(k, None)
        return None
    _cache.move_to_end(k)
    return hit[1]


def _cache_put(k, audio, now=None):
    now = time.time() if now is None else now
    _cache[k] = (now, audio)
    _cache.move_to_end(k)
    while len(_cache) > CACHE_MAX:
        _cache.popitem(last=False)


@app.after_request
def _cors(resp):
    resp.headers["Access-Control-Allow-Origin"] = _origin
    resp.headers["Access-Control-Allow-Methods"] = "POST, GET, OPTIONS"
    resp.headers["Access-Control-Allow-Headers"] = "Content-Type"
    resp.headers["Vary"] = "Origin"
    return resp


@app.get("/health")
def health():
    return jsonify(ok=True, ready=bool(_key()))


@app.route("/speak", methods=["OPTIONS"])
def speak_options():
    return ("", 204)


# English voices misread some Arabic names ("Alif" comes out "aleef"). Respell
# them for the English voice only; the text the person sees is untouched.
RESPELL = [(re.compile(r"\bAlif\b", re.I), "Allif")]


# The voice model varies a little from one run to the next, so the same line
# could come out "aleef" once and "allif" the next. A seed taken from the line
# itself makes a line sound the same every time (and after a restart). If a
# line ever comes out wrong, change SEED_SALT to re-roll every line.
SEED_SALT = "1"


def _seed(role, text, lang):
    h = hashlib.sha256(f"{SEED_SALT}|{role}|{lang}|{text}".encode("utf-8")).digest()
    return int.from_bytes(h[:4], "big")


def _respell(text, lang):
    if lang != "en":
        return text
    for pattern, spoken in RESPELL:
        text = pattern.sub(spoken, text)
    return text


@app.post("/speak")
def speak():
    origin = request.headers.get("Origin")
    if origin is not None and origin != _origin:
        return jsonify(error="origin not allowed"), 403
    if not _key():
        return jsonify(error="voice is not set up"), 503
    if _limited(_address()):
        return jsonify(error="too many requests"), 429

    body = request.get_json(silent=True)
    if not isinstance(body, dict):
        return jsonify(error="bad request"), 400
    role = body.get("role")
    text = body.get("text")
    lang = body.get("lang") or "en"
    if role not in ("hadi", "wasia"):
        return jsonify(error="role must be hadi or wasia"), 400
    if not isinstance(text, str) or not text.strip():
        return jsonify(error="text is required"), 400
    if not isinstance(lang, str) or len(lang) > 12:
        return jsonify(error="bad language"), 400
    text = text.strip()
    if len(text) > MAX_TEXT:
        return jsonify(error="text too long"), 413

    k = _cache_key(role, text, lang)
    audio = _cache_get(k)
    if audio is None:
        try:
            upstream = requests.post(
                ELEVEN_URL.format(voice_id=_voice_id(role)),
                params={"output_format": OUTPUT_FORMAT},
                headers={
                    "xi-api-key": _key(),
                    "Content-Type": "application/json",
                    "Accept": "audio/mpeg",
                },
                json={
                    "text": _respell(text, lang),
                    "model_id": MODEL_ID,
                    "seed": _seed(role, text, lang),
                    "voice_settings": VOICE_SETTINGS[role],
                },
                timeout=UPSTREAM_TIMEOUT,
            )
        except requests.RequestException:
            return jsonify(error="voice provider unavailable"), 502
        if upstream.status_code != 200 or not upstream.content:
            # The provider's message is not passed on: it can name the key.
            return jsonify(error="voice provider refused"), 502
        audio = upstream.content
        _cache_put(k, audio)

    return Response(
        audio,
        status=200,
        content_type="audio/mpeg",
        headers={"Cache-Control": "private, max-age=600"},
    )


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=int(os.environ.get("PORT", 10000)))
