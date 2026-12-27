import assert from 'node:assert/strict';
import { after, before, describe, it } from 'node:test';
import { AnthropicHadiModel, HadiModelError, memoryLine, type HadiModel, type HadiModelRequest } from '../src/hadi.js';
import { VERIFIER_MARK, parseUnsupported, removeSentences, NOTHING_LEFT } from '../src/hadiVerify.js';
import { call, makeCtx, signUp, type Ctx } from './helpers.js';

/** The call that wrote the answer (not the second check that follows it). */
function answerCall(m: { calls: HadiModelRequest[] }): HadiModelRequest {
  return m.calls.filter((c) => !c.system.startsWith(VERIFIER_MARK)).at(-1)!;
}

class FakeModel implements HadiModel {
  calls: HadiModelRequest[] = [];
  fail = false;
  async complete(req: HadiModelRequest): Promise<string> {
    this.calls.push(req);
    if (this.fail) throw new HadiModelError('boom');
    return 'A friendly answer.';
  }
}

describe('Hadi live-AI route', () => {
  const model = new FakeModel();
  let ctx: Ctx;
  before(async () => {
    ctx = await makeCtx({ hadiModel: model, env: { HADI_AI_DAILY_CAP: '3' } });
  });
  after(async () => {
    await ctx.close();
  });

  it('needs a signed-in person', async () => {
    const r = await call(ctx, 'POST', '/v1/hadi/ask', { body: { question: 'hello there' } });
    assert.equal(r.status, 401);
  });

  it('answers, and puts the guardrail and a plain memory line in the system prompt', async () => {
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: {
        question: 'What is the wisdom of fasting on Mondays?',
        history: [{ from: 'user', text: 'hi' }, { from: 'hadi', text: 'salam' }],
        memory: { roles: ['parent'], topics: ['fasting'], covered: ['tarawih-prayer'] },
      },
    });
    assert.equal(r.status, 200);
    assert.equal(r.json.text, 'A friendly answer.');
    const sent = answerCall(model);
    assert.match(sent.system, /Never invent a Qur’an verse/);
    assert.match(sent.system, /has children/);
    assert.match(sent.system, /fasting and Ramadan/);
    assert.match(sent.system, /tarawih prayer/);
    assert.equal(sent.messages.at(-1)!.role, 'user');
    assert.equal(sent.messages[0]!.role, 'user');
  });

  it('runs a question about another religion under the comparative rules', async () => {
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: { question: 'What does Adonai mean in Judaism?', mode: 'comparative' },
    });
    assert.equal(r.status, 200);
    const sent = answerCall(model);
    assert.match(sent.system, /Your own faith is Islam/);
    assert.match(sent.system, /Say whose view each statement is/);
    assert.match(sent.system, /never guess one/);
    // The safety lines stay in the comparative rules.
    assert.match(sent.system, /Never write a Qur’an verse or a hadith yourself/);
    assert.match(sent.system, /crisis line/);
    assert.match(sent.system, /Never say who will go to heaven or hell/);
  });

  it('runs an everyday question under the general rules, with the safety lines kept', async () => {
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: { question: 'How do I get a stain out of a white shirt?', mode: 'general' },
    });
    assert.equal(r.status, 200);
    const sent = answerCall(model);
    assert.match(sent.system, /help with everyday life/);
    assert.match(sent.system, /never issue a fatwa/);
    assert.match(sent.system, /Never write a Qur’an verse or a hadith yourself/);
    assert.match(sent.system, /crisis line/);
  });

  it('defaults to the Islamic grounding rules, and refuses an unknown mode', async () => {
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: { question: 'What is the wisdom of fasting?' },
    });
    assert.equal(r.status, 200);
    assert.match(answerCall(model).system, /Answer only from the grounding text/);
    const bad = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: { question: 'a fair question', mode: 'anything' },
    });
    assert.equal(bad.status, 400);
  });

  it('runs a child’s question under Wasia’s rules, fitted to the age band, with no memory', async () => {
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: {
        question: 'THE LESSON IN FRONT OF THE STUDENT: Alif\nStudent asks: what is alif?',
        mode: 'student',
        ageBand: '5-8',
        maxReplyChars: 4000,
        memory: { roles: ['parent'], topics: ['fasting'], covered: ['tarawih-prayer'] },
      },
    });
    assert.equal(r.status, 200);
    const sent = answerCall(model);
    assert.match(sent.system, /You are Wasia/);
    assert.match(sent.system, /aged 5 to 8: very short sentences/);
    assert.match(sent.system, /Answer ONLY from the lesson text/);
    assert.match(sent.system, /never a friend or a family member/);
    assert.match(sent.system, /never keep a secret/);
    assert.match(sent.system, /tell them kindly to tell a trusted adult now/);
    // Nothing about the person reaches the model, even when the request sends it.
    assert.doesNotMatch(sent.system, /has children/);
    assert.doesNotMatch(sent.system, /fasting and Ramadan/);
    assert.doesNotMatch(sent.system, /tarawih/);
    // The reply is kept short for a child, whatever the request asks for.
    assert.match(sent.system, /under 700 characters/);
  });

  it('defaults a child’s age band to 9 to 12 and refuses an unknown band', async () => {
    const s = await signUp(ctx);
    await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'a lesson question', mode: 'student' } });
    assert.match(answerCall(model).system, /aged 9 to 12/);
    const bad = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: { question: 'a lesson question', mode: 'student', ageBand: '3-4' },
    });
    assert.equal(bad.status, 400);
  });

  it('refuses memory that is not from the fixed lists', async () => {
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: { question: 'a fair question', memory: { roles: ['depressed'] } },
    });
    assert.equal(r.status, 400);
    const r2 = await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: { question: 'a fair question', memory: { covered: ['My secret words!'] } },
    });
    assert.equal(r2.status, 400);
  });

  it('enforces the daily cap on the server, per person, and resets the next day', async () => {
    const a = await signUp(ctx);
    const b = await signUp(ctx);
    for (let i = 0; i < 3; i++) {
      assert.equal((await call(ctx, 'POST', '/v1/hadi/ask', { token: a.token, body: { question: `question ${i} here` } })).status, 200);
      ctx.clock.advanceMs(7_000); // stay under the per-minute limiter
    }
    ctx.clock.advanceMs(60_000);
    const over = await call(ctx, 'POST', '/v1/hadi/ask', { token: a.token, body: { question: 'one more please' } });
    assert.equal(over.status, 429);
    assert.equal(over.json.error.code, 'hadi_cap_reached');
    assert.equal((await call(ctx, 'POST', '/v1/hadi/ask', { token: b.token, body: { question: 'my first today' } })).status, 200);
    ctx.clock.advanceMs(24 * 3_600_000);
    assert.equal((await call(ctx, 'POST', '/v1/hadi/ask', { token: a.token, body: { question: 'a new day now' } })).status, 200);
  });

  it('does not charge a failed model call', async () => {
    const s = await signUp(ctx);
    model.fail = true;
    for (let i = 0; i < 4; i++) {
      const r = await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: `failing ${i} one` } });
      assert.equal(r.status, 502);
      ctx.clock.advanceMs(7_000);
    }
    model.fail = false;
    ctx.clock.advanceMs(60_000);
    assert.equal((await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'now it works' } })).status, 200);
  });

  it('stores no words: the usage table holds only counts', async () => {
    const cols = await ctx.db.query<{ column_name: string }>(
      `select column_name from information_schema.columns where table_name = 'hadi_ai_usage' order by 1`,
    );
    assert.deepEqual(cols.rows.map((c) => c.column_name), ['count', 'day', 'user_id']);
  });
});

describe('Hadi route without a key', () => {
  it('answers 503, never a guess', async () => {
    const ctx = await makeCtx();
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'a question here' } });
    assert.equal(r.status, 503);
    assert.equal(r.json.error.code, 'hadi_unavailable');
    await ctx.close();
  });
});

describe('AnthropicHadiModel', () => {
  it('sends the key as a header only and reads the text blocks', async () => {
    let seen: { url: string; init: RequestInit } | undefined;
    const m = new AnthropicHadiModel('k-test', 'small-model', 'https://example.test/v1/messages', (async (url: string, init: RequestInit) => {
      seen = { url, init };
      return new Response(JSON.stringify({ content: [{ type: 'text', text: ' Hello ' }] }), { status: 200 });
    }) as unknown as typeof fetch);
    const out = await m.complete({ system: 's', messages: [{ role: 'user', content: 'q' }], maxTokens: 50, preferSmall: true });
    assert.equal(out, 'Hello');
    assert.equal((seen!.init.headers as Record<string, string>)['x-api-key'], 'k-test');
    assert.ok(!String(seen!.init.body).includes('k-test'));
  });
  it('turns a provider error into a model error', async () => {
    const m = new AnthropicHadiModel('k', 'm', 'https://example.test', (async () => new Response('no', { status: 500 })) as unknown as typeof fetch);
    await assert.rejects(m.complete({ system: 's', messages: [], maxTokens: 50, preferSmall: true }), HadiModelError);
  });
});

describe('memoryLine', () => {
  it('is empty with nothing known', () => {
    assert.equal(memoryLine({ roles: [], topics: [], covered: [] }), '');
  });
});


/** Answers with a fixed text; checks with a fixed JSON (or junk). */
class CheckedModel implements HadiModel {
  calls: HadiModelRequest[] = [];
  answer = 'Prayer is a daily act of worship. Allah has set it at five times. Everyone prays for exactly 11 minutes.';
  verdict = '{"unsupported":["Everyone prays for exactly 11 minutes."]}';
  async complete(req: HadiModelRequest): Promise<string> {
    this.calls.push(req);
    return req.system.startsWith(VERIFIER_MARK) ? this.verdict : this.answer;
  }
}

describe('Hadi second check', () => {
  const model = new CheckedModel();
  let ctx: Ctx;
  before(async () => {
    ctx = await makeCtx({ hadiModel: model });
  });
  after(async () => {
    await ctx.close();
  });

  it('removes only the sentences the check names, and says how many', async () => {
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'How often do Muslims pray?' } });
    assert.equal(r.status, 200);
    assert.equal(r.json.text, 'Prayer is a daily act of worship. Allah has set it at five times.');
    assert.equal(r.json.removed, 1);
    assert.equal(r.json.checked, true);
  });

  it('shows the checker the evidence the app sent and the answer, under strict instructions', async () => {
    const s = await signUp(ctx);
    ctx.clock.advanceMs(7_000);
    await call(ctx, 'POST', '/v1/hadi/ask', {
      token: s.token,
      body: { question: 'PASSAGES: q:2:183 fasting\nUser’s question: why fast?' },
    });
    const v = model.calls.at(-1)!;
    assert.ok(v.system.startsWith(VERIFIER_MARK));
    assert.match(v.messages[0]!.content, /EVIDENCE:\nPASSAGES: q:2:183 fasting/);
    assert.match(v.messages[0]!.content, /ANSWER:\nPrayer is a daily act/);
    assert.equal(v.preferSmall, true);
  });

  it('uses the child checker for a child’s question', async () => {
    const s = await signUp(ctx);
    ctx.clock.advanceMs(7_000);
    await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'lesson text. Student asks: why?', mode: 'student' } });
    assert.match(model.calls.at(-1)!.system, /not suitable for a child/);
  });

  it('uses the comparative checker for a comparative question', async () => {
    const s = await signUp(ctx);
    ctx.clock.advanceMs(7_000);
    await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'What does Adonai mean?', mode: 'comparative' } });
    assert.match(model.calls.at(-1)!.system, /about another religion/);
  });

  it('passes an unusable check through unchanged, marked as not checked', async () => {
    const s = await signUp(ctx);
    ctx.clock.advanceMs(7_000);
    model.verdict = 'I think it is fine!';
    const r = await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'How often do Muslims pray?' } });
    assert.equal(r.status, 200);
    assert.match(r.json.text, /exactly 11 minutes/);
    assert.equal(r.json.checked, false);
    assert.equal(r.json.removed, 0);
    model.verdict = '{"unsupported":["Everyone prays for exactly 11 minutes."]}';
  });

  it('never trusts a sentence the answer does not contain', async () => {
    const s = await signUp(ctx);
    ctx.clock.advanceMs(7_000);
    model.verdict = '{"unsupported":["A sentence that was never written."]}';
    const r = await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'How often do Muslims pray?' } });
    assert.equal(r.json.removed, 0);
    assert.match(r.json.text, /exactly 11 minutes/);
    model.verdict = '{"unsupported":["Everyone prays for exactly 11 minutes."]}';
  });

  it('says so, in place of a stub, when most of the answer is removed', async () => {
    const s = await signUp(ctx);
    ctx.clock.advanceMs(7_000);
    model.answer = 'First claim. Second claim.';
    model.verdict = '{"unsupported":["First claim.","Second claim."]}';
    const r = await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'a fair question' } });
    assert.equal(r.json.text, NOTHING_LEFT);
    model.answer = 'Prayer is a daily act of worship. Allah has set it at five times. Everyone prays for exactly 11 minutes.';
    model.verdict = '{"unsupported":["Everyone prays for exactly 11 minutes."]}';
  });
});

describe('Hadi second check can be switched off', () => {
  const model = new CheckedModel();
  let ctx: Ctx;
  before(async () => {
    ctx = await makeCtx({ hadiModel: model, env: { HADI_VERIFY: 'off' } });
  });
  after(async () => {
    await ctx.close();
  });
  it('makes one call and reports not checked', async () => {
    const s = await signUp(ctx);
    const r = await call(ctx, 'POST', '/v1/hadi/ask', { token: s.token, body: { question: 'How often do Muslims pray?' } });
    assert.equal(model.calls.length, 1);
    assert.equal(r.json.checked, false);
    assert.match(r.json.text, /exactly 11 minutes/);
  });
});

describe('check helpers', () => {
  it('reads the checker’s JSON even with words around it, and refuses anything else', () => {
    assert.deepEqual(parseUnsupported('Here: {"unsupported":["a b.","c d."]} done'), ['a b.', 'c d.']);
    assert.deepEqual(parseUnsupported('{"unsupported":[]}'), []);
    assert.equal(parseUnsupported('fine'), null);
    assert.equal(parseUnsupported('{"other":1}'), null);
    assert.equal(parseUnsupported('{"unsupported":"x"}'), null);
    assert.equal(parseUnsupported('{ not json }'), null);
  });
  it('removes whole sentences exactly, keeping line breaks', () => {
    const r = removeSentences('One is true.\nTwo is false. Three is true.', ['Two is false.']);
    assert.equal(r.text, 'One is true.\nThree is true.');
    assert.equal(r.removed, 1);
  });
});
