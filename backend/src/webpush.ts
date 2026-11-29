import { createRequire } from 'node:module';
import type { FastifyInstance } from 'fastify';
import { z } from 'zod';
import type { Config } from './config.js';
import type { Deps } from './context.js';
import type { Db } from './db.js';
import { badRequest } from './errors.js';
import { limit } from './guards.js';
import { parse } from './validate.js';

/**
 * Anonymous web push for prayer times. The page hands over its browser
 * subscription and up to a fortnight of (time, title) pairs it computed on the
 * device; the service wakes the browser at each time. No account, no
 * location: the server never learns where the person is, only when to ring.
 * The browser's own notification sound plays; browsers cannot play a custom
 * adhan from a push (the native apps do that themselves).
 */

// web-push is CommonJS; loading it this way works under node, tsx and tsc.
const webpush = createRequire(import.meta.url)('web-push') as typeof import('web-push');

export interface PushSubscriptionJson {
  endpoint: string;
  p256dh: string;
  auth: string;
}

export interface PushMessage {
  title: string;
  body: string;
  tag: string;
}

export type PushResult = 'sent' | 'gone' | 'failed';

export interface PushSender {
  send(sub: PushSubscriptionJson, msg: PushMessage): Promise<PushResult>;
}

/** Real sender; null when the VAPID keys are not configured. */
export function createPushSender(config: Config): PushSender | undefined {
  const { vapidPublicKey: pub, vapidPrivateKey: priv } = config;
  if (!pub || !priv) return undefined;
  webpush.setVapidDetails(config.vapidSubject, pub, priv);
  return {
    async send(sub, msg) {
      try {
        await webpush.sendNotification(
          { endpoint: sub.endpoint, keys: { p256dh: sub.p256dh, auth: sub.auth } },
          JSON.stringify(msg),
          { TTL: 600, urgency: 'high' },
        );
        return 'sent';
      } catch (err) {
        const code = (err as { statusCode?: number }).statusCode;
        return code === 404 || code === 410 ? 'gone' : 'failed';
      }
    },
  };
}

const MAX_ITEMS = 100;
const HORIZON_MS = 15 * 86_400_000;

const body = z.object({
  subscription: z.object({
    endpoint: z.string().url().max(1000).refine((u) => u.startsWith('https://'), 'https only'),
    keys: z.object({ p256dh: z.string().min(10).max(200), auth: z.string().min(8).max(100) }),
  }),
  items: z
    .array(
      z.object({
        at: z.string().datetime(),
        title: z.string().min(1).max(80),
        body: z.string().max(120).default(''),
        tag: z.string().max(40).default(''),
      }),
    )
    .max(MAX_ITEMS),
});

const unsubscribeBody = z.object({ endpoint: z.string().url().max(1000) });

export async function registerWebPushRoutes(app: FastifyInstance, deps: Deps): Promise<void> {
  const { db, config } = deps;
  const rate = limit(deps, { name: 'push', max: 60, windowSec: 3600, by: 'ip' });

  app.get('/v1/push/key', { preHandler: [rate] }, async (_request, reply) => {
    if (!config.vapidPublicKey || !config.vapidPrivateKey) {
      void reply.code(503);
      return { error: { code: 'push_unavailable', message: 'Web push is not switched on.' } };
    }
    return { publicKey: config.vapidPublicKey };
  });

  /** Replaces this browser's whole future schedule (idempotent). */
  app.put('/v1/push/schedule', { preHandler: [rate] }, async (request, reply) => {
    if (!config.vapidPublicKey || !config.vapidPrivateKey) {
      void reply.code(503);
      return { error: { code: 'push_unavailable', message: 'Web push is not switched on.' } };
    }
    const b = parse(body, request.body);
    const now = deps.now();
    const horizon = now.getTime() + HORIZON_MS;
    const items = b.items.filter((i) => {
      const t = new Date(i.at).getTime();
      return t > now.getTime() && t <= horizon;
    });
    if (b.items.length > 0 && items.length === 0) {
      throw badRequest('validation_failed', 'No time is in the next two weeks.');
    }
    const { endpoint, keys } = b.subscription;
    await db.tx(async (q) => {
      await q.query(
        `insert into web_push_subs (endpoint, p256dh, auth_secret, created_at, refreshed_at)
              values ($1, $2, $3, $4, $4)
         on conflict (endpoint) do update
              set p256dh = excluded.p256dh, auth_secret = excluded.auth_secret, refreshed_at = excluded.refreshed_at`,
        [endpoint, keys.p256dh, keys.auth, now],
      );
      await q.query('delete from web_push_queue where endpoint = $1 and sent_at is null', [endpoint]);
      for (const i of items) {
        await q.query(
          'insert into web_push_queue (endpoint, fire_at, title, body, tag) values ($1, $2, $3, $4, $5)',
          [endpoint, new Date(i.at), i.title, i.body, i.tag],
        );
      }
    });
    return reply.code(200).send({ queued: items.length });
  });

  app.delete('/v1/push/subscription', { preHandler: [rate] }, async (request, reply) => {
    const b = parse(unsubscribeBody, request.body);
    await db.query('delete from web_push_subs where endpoint = $1', [b.endpoint]);
    return reply.code(204).send();
  });
}

export interface PushJobResult {
  sent: number;
  gone: number;
  failed: number;
}

/**
 * Sends what is due (at most five minutes late; older times are dropped, since
 * a late "it is now Fajr" is worse than none). Idempotent: a row is marked
 * sent before the next tick can pick it up.
 */
export async function runPushJobs(db: Db, sender: PushSender | undefined, now: Date): Promise<PushJobResult> {
  const out: PushJobResult = { sent: 0, gone: 0, failed: 0 };
  if (!sender) return out;
  await db.query('update web_push_queue set sent_at = $1 where sent_at is null and fire_at < $2', [
    now,
    new Date(now.getTime() - 5 * 60_000),
  ]);
  const due = await db.query<{
    id: string;
    endpoint: string;
    p256dh: string;
    auth_secret: string;
    title: string;
    body: string;
    tag: string;
  }>(
    `update web_push_queue q set sent_at = $1
       from web_push_subs s
      where q.endpoint = s.endpoint and q.sent_at is null and q.fire_at <= $1
  returning q.id::text as id, q.endpoint, s.p256dh, s.auth_secret, q.title, q.body, q.tag`,
    [now],
  );
  for (const r of due.rows) {
    const res = await sender.send(
      { endpoint: r.endpoint, p256dh: r.p256dh, auth: r.auth_secret },
      { title: r.title, body: r.body, tag: r.tag },
    );
    if (res === 'sent') out.sent++;
    else if (res === 'gone') {
      out.gone++;
      await db.query('delete from web_push_subs where endpoint = $1', [r.endpoint]);
    } else out.failed++;
  }
  return out;
}

/** Hourly tidy: finished rows, and subscriptions not refreshed for 60 days. */
export async function runPushRetention(db: Db, now: Date): Promise<number> {
  const a = await db.query('delete from web_push_queue where sent_at is not null and sent_at < $1', [
    new Date(now.getTime() - 86_400_000),
  ]);
  const b = await db.query('delete from web_push_subs where refreshed_at < $1', [
    new Date(now.getTime() - 60 * 86_400_000),
  ]);
  return (a.rowCount ?? 0) + (b.rowCount ?? 0);
}
