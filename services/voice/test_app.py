"""Relay tests. ElevenLabs is mocked: no key, no network."""
import os
import sys
import unittest
from unittest import mock

sys.path.insert(0, os.path.dirname(__file__))

import app as relay  # noqa: E402


class _Resp:
    def __init__(self, status=200, content=b"ID3fakeaudio"):
        self.status_code = status
        self.content = content


class RelayTests(unittest.TestCase):
    def setUp(self):
        relay._cache.clear()
        relay._hits.clear()
        self.env = mock.patch.dict(
            os.environ,
            {"ELEVENLABS_API_KEY": "test-key-not-real"},
            clear=False,
        )
        self.env.start()
        for name in ("HADI_VOICE_ID", "WASIA_VOICE_ID"):
            os.environ.pop(name, None)
        self.c = relay.app.test_client()

    def tearDown(self):
        self.env.stop()

    def post(self, body, **kw):
        return self.c.post("/speak", json=body, **kw)

    def test_health_reports_ready(self):
        self.assertEqual(self.c.get("/health").get_json(), {"ok": True, "ready": True})
        with mock.patch.dict(os.environ, {"ELEVENLABS_API_KEY": ""}):
            self.assertEqual(
                self.c.get("/health").get_json(), {"ok": True, "ready": False}
            )

    def test_503_without_key(self):
        with mock.patch.dict(os.environ, {"ELEVENLABS_API_KEY": ""}):
            r = self.post({"role": "hadi", "text": "Peace be upon you."})
        self.assertEqual(r.status_code, 503)

    def test_hadi_speaks_with_a_man_and_wasia_with_a_woman(self):
        with mock.patch.object(relay.requests, "post", return_value=_Resp()) as p:
            r1 = self.post({"role": "hadi", "text": "Peace be upon you."})
            r2 = self.post({"role": "wasia", "text": "Peace be upon you."})
        self.assertEqual(r1.status_code, 200)
        self.assertEqual(r1.content_type, "audio/mpeg")
        self.assertEqual(r2.status_code, 200)
        urls = [c.args[0] for c in p.call_args_list]
        self.assertTrue(urls[0].endswith(relay.DEFAULT_VOICES["hadi"]))
        self.assertTrue(urls[1].endswith(relay.DEFAULT_VOICES["wasia"]))
        self.assertNotEqual(relay.DEFAULT_VOICES["hadi"], relay.DEFAULT_VOICES["wasia"])
        self.assertEqual(p.call_args_list[0].kwargs["json"]["model_id"], relay.MODEL_ID)

    def test_voice_ids_can_be_set_but_role_still_decides(self):
        with mock.patch.dict(
            os.environ, {"HADI_VOICE_ID": "manvoice1", "WASIA_VOICE_ID": "womanvoice2"}
        ):
            with mock.patch.object(relay.requests, "post", return_value=_Resp()) as p:
                self.post({"role": "hadi", "text": "One."})
                self.post({"role": "wasia", "text": "Two."})
        self.assertTrue(p.call_args_list[0].args[0].endswith("manvoice1"))
        self.assertTrue(p.call_args_list[1].args[0].endswith("womanvoice2"))

    def test_there_is_no_way_to_swap_the_roles(self):
        with mock.patch.object(relay.requests, "post", return_value=_Resp()) as p:
            r = self.post(
                {"role": "hadi", "text": "Hi.", "voice_id": "other", "gender": "female"}
            )
        self.assertEqual(r.status_code, 200)
        self.assertTrue(p.call_args.args[0].endswith(relay.DEFAULT_VOICES["hadi"]))

    def test_bad_requests(self):
        self.assertEqual(self.post({"role": "noor", "text": "x"}).status_code, 400)
        self.assertEqual(self.post({"role": "hadi", "text": "  "}).status_code, 400)
        self.assertEqual(self.post({"role": "hadi"}).status_code, 400)
        self.assertEqual(self.post({"role": "hadi", "text": 5}).status_code, 400)
        r = self.c.post("/speak", data="not json", content_type="text/plain")
        self.assertEqual(r.status_code, 400)

    def test_text_cap(self):
        r = self.post({"role": "hadi", "text": "a" * (relay.MAX_TEXT + 1)})
        self.assertEqual(r.status_code, 413)
        with mock.patch.object(relay.requests, "post", return_value=_Resp()):
            ok = self.post({"role": "hadi", "text": "a" * relay.MAX_TEXT})
        self.assertEqual(ok.status_code, 200)

    def test_other_origins_are_refused(self):
        r = self.post(
            {"role": "hadi", "text": "Hi."}, headers={"Origin": "https://evil.example"}
        )
        self.assertEqual(r.status_code, 403)
        with mock.patch.object(relay.requests, "post", return_value=_Resp()):
            ok = self.post(
                {"role": "hadi", "text": "Hi."}, headers={"Origin": relay._origin}
            )
        self.assertEqual(ok.status_code, 200)
        self.assertEqual(ok.headers["Access-Control-Allow-Origin"], relay._origin)

    def test_identical_requests_are_cached(self):
        with mock.patch.object(relay.requests, "post", return_value=_Resp()) as p:
            self.post({"role": "wasia", "text": "Bismillah."})
            self.post({"role": "wasia", "text": "Bismillah."})
            self.post({"role": "hadi", "text": "Bismillah."})
        self.assertEqual(p.call_count, 2)

    def test_rate_limit(self):
        with mock.patch.object(relay, "_rate", 3):
            with mock.patch.object(relay.requests, "post", return_value=_Resp()):
                codes = [
                    self.post({"role": "hadi", "text": f"line {i}"}).status_code
                    for i in range(5)
                ]
        self.assertEqual(codes, [200, 200, 200, 429, 429])

    def test_provider_errors_do_not_leak(self):
        bad = _Resp(401, b'{"detail":"invalid key test-key-not-real"}')
        with mock.patch.object(relay.requests, "post", return_value=bad):
            r = self.post({"role": "hadi", "text": "Hi."})
        self.assertEqual(r.status_code, 502)
        self.assertNotIn(b"test-key-not-real", r.data)
        with mock.patch.object(
            relay.requests, "post", side_effect=relay.requests.Timeout("slow")
        ):
            r = self.post({"role": "hadi", "text": "Hi again."})
        self.assertEqual(r.status_code, 502)

    def test_the_key_is_sent_only_upstream(self):
        with mock.patch.object(relay.requests, "post", return_value=_Resp()) as p:
            r = self.post({"role": "hadi", "text": "Hello."})
        self.assertEqual(p.call_args.kwargs["headers"]["xi-api-key"], "test-key-not-real")
        self.assertNotIn(b"test-key-not-real", r.data)
        self.assertNotIn("test-key-not-real", str(r.headers))


if __name__ == "__main__":
    unittest.main()


def test_respell_alif_for_english_only():
    import app as relay
    assert relay._respell("Today we meet Alif (ا).", "en") == "Today we meet Allif (ا)."
    assert relay._respell("alif", "en") == "Allif"
    assert relay._respell("Alif", "ar") == "Alif"
    assert relay._respell("Alifa", "en") == "Alifa"


def test_seed_is_stable_per_line_and_differs_between_lines():
    import app as relay
    assert relay._seed("wasia", "Alif", "en") == relay._seed("wasia", "Alif", "en")
    assert relay._seed("wasia", "Alif", "en") != relay._seed("hadi", "Alif", "en")
    assert relay._seed("wasia", "Alif", "en") != relay._seed("wasia", "Ba", "en")
    assert 0 <= relay._seed("wasia", "x", "en") < 2**32
