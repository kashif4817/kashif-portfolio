-- ─────────────────────────────────────────────────────────────
-- 2026-12-03 · Project highlights (+ corrected SoloSafe description)
-- Run in Supabase → SQL Editor → New query → Run. Safe to re-run.
-- Run it before saving a project from the admin panel with the new code.
-- Every highlight was checked against the project's source code.
-- ─────────────────────────────────────────────────────────────

begin;

alter table public.projects
  add column if not exists highlights text[] not null default '{}';

update public.projects set
  highlights = array[
    'Every REST and socket query runs through a per-request Supabase client carrying the user''s JWT, so Postgres row-level security enforces chat membership.',
    'Chats paint instantly from a TanStack Query cache persisted to IndexedDB, with socket events patched straight into it and a refetch on reconnect.',
    'Messages fan out to per-user Socket.IO rooms, so chats created mid-session stay live, and read receipts respect each member''s privacy setting.',
    'Anonymous temporary chats run on a separate Socket.IO namespace held only in server memory, with per-IP and per-socket rate limits.'
  ]
where title = 'NexTalk';

update public.projects set
  highlights = array[
    'Signaling runs over Supabase Realtime broadcast and presence, with perfect negotiation so mid-call renegotiation for screen share and ICE restarts stays glare-safe.',
    'Recording composites every tile onto a canvas and mixes all participants'' audio, including shared-tab sound, through the Web Audio API into one stream.',
    'Full-mesh WebRTC splits a fixed upload budget across peers with RTCRtpSender.setParameters, so per-peer bitrate scales down as the call grows.',
    'Recordings upload straight from the browser to Cloudflare R2 with presigned PUTs, and permanent watch links mint a fresh six-hour presigned GET on each visit.'
  ]
where title = 'Cove';

update public.projects set
  highlights = array[
    'Items are encrypted in the browser with AES-256-GCM under a per-user data key, which the server stores wrapped with a PBKDF2-derived key.',
    'Lists render from an encrypted IndexedDB mirror, and offline edits queue in a coalescing outbox whose client-chosen IDs make retries idempotent.',
    'The proxy tells an unreachable auth server apart from a rejected token, returning a 503 that the service worker answers with the cached vault.',
    'Storage quota is reserved atomically in Postgres before each Backblaze B2 upload and released on failure, so concurrent saves can''t overshoot it.'
  ],
  description = 'Personal vault for passwords, cards, ID documents, notes, photos and files. Vault items are encrypted in the browser with AES-256-GCM before they are stored, and the vault keeps working offline.'
where title = 'SoloSafe';

update public.projects set
  highlights = array[
    'Saved codes need no accounts: each browser sends a random 256-bit token, and Postgres row-level security only exposes rows matching its SHA-256 hash.',
    'Exports PNG, JPG, SVG and print-ready PDF entirely in the browser, embedding frame fonts as base64 WOFF2 and writing the PDF by hand without a library.',
    'A live scan-ability check combines WCAG contrast with logo coverage versus error-correction recovery, and blocks downloads below a 2:1 contrast ratio.',
    'A hand-written service worker precaches every page by crawling its scripts and stylesheets for lazy-loaded chunks, so the whole app works offline.'
  ]
where title = 'QR Studio';

commit;

-- Make the Supabase API see the new column right away
notify pgrst, 'reload schema';

-- Check: each project should show 4 highlights
select sort_order, title, cardinality(highlights) as highlights
from public.projects
order by sort_order;
