import assert from 'node:assert/strict';
import { after, before, describe, it } from 'node:test';
import { runPushJobs, runPushRetention, type PushSender } from '../src/webpush.js';
import { call, makeCtx, type Ctx } from './helpers.js';

const KEYS = { VAPID_PUBLIC_KEY: 'B'.repeat(87), VAPID_PRIVATE_KEY: 'k'.repeat(43) };
const sub = { endpoint: 'https://push.example.test/abc', keys: { p256dh: 'p'.repeat(20), auth: 'a'.repeat(12) } };

describe('web push', () => {
  let ctx: Ctx;
  before(async () => {
    ctx = await makeCtx({ env: KEYS });
  });
  after(async () => {
    await ctx.close();
  });

  const at = (min: number) => new Date(ctx.clock.now().getTime() + min * 60_000).toISOString();

  it('hands out the public key, and says 503 when not configured', async () => {
    const r = await call(ctx, 'GET', '/v1/push/key');
    assert.equal(r.status, 200);
    assert.equal(r.json.publicKey, KEYS.VAPID_PUBLIC_KEY);
    const off = await makeCtx();
    assert.equal((await call(off, 'GET', '/v1/push/key')).status, 503);
    assert.equal((await call(off, 'PUT', '/v1/push/schedule', { body: { subscription: sub, items: [] } })).status, 503);
    await off.close();
  });

  it('replaces the whole schedule, keeps only the next two weeks, and needs https', async () => {
    const put = (items: unknown[], s = sub) => call(ctx, 'PUT', '/v1/push/schedule', { body: { subscription: s, items } });
    assert.equal((await put([{ at: at(10), title: 'Fajr' }, { at: at(20), title: 'Dhuhr' }])).json.queued, 2);
    assert.equal((await put([{ at: at(30), title: 'Asr' }])).json.queued, 1);
    const rows = await ctx.db.query('select title from web_push_queue where endpoint = $1', [sub.endpoint]);
    assert.deepEqual(rows.rows.map((r: any) => r.title), ['Asr']);
    assert.equal((await put([{ at: at(60 * 24 * 40), title: 'Far' }])).status, 400);
    assert.equal((await put([{ at: at(5), title: 'x' }], { ...sub, endpoint: 'http://insecure.test/x' })).status, 400);
    assert.equal((await put(Array.from({ length: 101 }, () => ({ at: at(5), title: 'x' })))).status, 400);
  });

  it('sends what is due once, drops what is stale, and forgets gone subscriptions', async () => {
    await call(ctx, 'PUT', '/v1/push/schedule', {
      body: { subscription: sub, items: [{ at: at(1), title: 'Maghrib', tag: 'maghrib' }, { at: at(2), title: 'Isha' }] },
    });
    const sent: string[] = [];
    let verdict: 'sent' | 'gone' = 'sent';
    const sender: PushSender = { send: async (_s, m) => (sent.push(m.title), verdict) };
    assert.deepEqual(await runPushJobs(ctx.db, sender, ctx.clock.now()), { sent: 0, gone: 0, failed: 0 });
    ctx.clock.advanceMs(90_000);
    assert.equal((await runPushJobs(ctx.db, sender, ctx.clock.now())).sent, 1);
    assert.equal((await runPushJobs(ctx.db, sender, ctx.clock.now())).sent, 0);
    ctx.clock.advanceMs(10 * 60_000);
    assert.equal((await runPushJobs(ctx.db, sender, ctx.clock.now())).sent, 0, 'ten minutes late is dropped');
    assert.deepEqual(sent, ['Maghrib']);
    await call(ctx, 'PUT', '/v1/push/schedule', { body: { subscription: sub, items: [{ at: at(1), title: 'Fajr' }] } });
    ctx.clock.advanceMs(90_000);
    verdict = 'gone';
    assert.equal((await runPushJobs(ctx.db, sender, ctx.clock.now())).gone, 1);
    assert.equal((await ctx.db.query('select 1 from web_push_subs')).rowCount, 0);
  });

  it('unsubscribes and tidies', async () => {
    await call(ctx, 'PUT', '/v1/push/schedule', { body: { subscription: sub, items: [{ at: at(5), title: 'x' }] } });
    assert.equal((await call(ctx, 'DELETE', '/v1/push/subscription', { body: { endpoint: sub.endpoint } })).status, 204);
    assert.equal((await ctx.db.query('select 1 from web_push_queue')).rowCount, 0);
    await call(ctx, 'PUT', '/v1/push/schedule', { body: { subscription: sub, items: [] } });
    ctx.clock.advanceMs(61 * 86_400_000);
    assert.ok((await runPushRetention(ctx.db, ctx.clock.now())) >= 1);
  });
});
