-- 0009_web_push: anonymous prayer-time web push.
-- A browser subscription and the times it asked to be woken at. No account,
-- no location, no name: the schedule is a list of instants and a short title.
-- Rows are removed when the browser says the subscription is gone, when a
-- time has passed, and after 60 days without a refresh.

create table web_push_subs (
  endpoint    text primary key,
  p256dh      text not null,
  auth_secret text not null,
  created_at  timestamptz not null default now(),
  refreshed_at timestamptz not null default now()
);

create table web_push_queue (
  id        bigserial primary key,
  endpoint  text not null references web_push_subs (endpoint) on delete cascade,
  fire_at   timestamptz not null,
  title     text not null,
  body      text not null default '',
  tag       text not null default '',
  sent_at   timestamptz
);
create index web_push_queue_due_idx on web_push_queue (fire_at) where sent_at is null;
create index web_push_queue_endpoint_idx on web_push_queue (endpoint);
