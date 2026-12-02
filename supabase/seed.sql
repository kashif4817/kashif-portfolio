-- ─────────────────────────────────────────────────────────────
-- Portfolio: seed projects
-- Run AFTER schema.sql.
-- Safe to re-run — skipped if the projects table already has rows.
-- Images live in public/projects/<project>/ and are served from the site.
-- github is null where the repo is private, so no GitHub button is shown.
-- Every highlight was checked against the project's source code.
-- ─────────────────────────────────────────────────────────────

do $$
begin
  if not exists (select 1 from public.projects limit 1) then

    insert into public.projects
      (title, badge, description, highlights, tech, link, github, images, category, featured, sort_order)
    values

      (
        'NexTalk',
        'Real-time',
        'Real-time team chat with channels, direct messages, voice notes and file sharing, plus anonymous temporary chats that self-destruct. React front end with its own Node.js, Express and Socket.IO back end.',
        array[
          'Every REST and socket query runs through a per-request Supabase client carrying the user''s JWT, so Postgres row-level security enforces chat membership.',
          'Chats paint instantly from a TanStack Query cache persisted to IndexedDB, with socket events patched straight into it and a refetch on reconnect.',
          'Messages fan out to per-user Socket.IO rooms, so chats created mid-session stay live, and read receipts respect each member''s privacy setting.',
          'Anonymous temporary chats run on a separate Socket.IO namespace held only in server memory, with per-IP and per-socket rate limits.'
        ],
        array['React', 'Node.js', 'Express', 'Socket.IO', 'PostgreSQL', 'Supabase', 'Cloudinary', 'TanStack Query', 'Tailwind CSS'],
        'https://nextalk.codeflyx.online/',
        'https://github.com/kashif4817/nextalk-frontend',
        array[
          '/projects/nextalk/1-home.webp',
          '/projects/nextalk/2-chat.webp',
          '/projects/nextalk/3-temp-chat.webp',
          '/projects/nextalk/4-features.webp',
          '/projects/nextalk/5-sign-in.webp'
        ],
        'fullstack', true, 1
      ),

      (
        'Cove',
        'WebRTC',
        'Video meetings in the browser: create a room, share the link and talk, with nothing to install. Peer-to-peer HD video over WebRTC, screen sharing, host controls, and local or cloud recording with shareable links.',
        array[
          'Signaling runs over Supabase Realtime broadcast and presence, with perfect negotiation so mid-call renegotiation for screen share and ICE restarts stays glare-safe.',
          'Recording composites every tile onto a canvas and mixes all participants'' audio, including shared-tab sound, through the Web Audio API into one stream.',
          'Full-mesh WebRTC splits a fixed upload budget across peers with RTCRtpSender.setParameters, so per-peer bitrate scales down as the call grows.',
          'Recordings upload straight from the browser to Cloudflare R2 with presigned PUTs, and permanent watch links mint a fresh six-hour presigned GET on each visit.'
        ],
        array['Next.js', 'WebRTC', 'Supabase Realtime', 'Cloudflare R2', 'Tailwind CSS'],
        'https://cove.codeflyx.online/',
        null,
        array[
          '/projects/cove/1-home.webp',
          '/projects/cove/2-features.webp',
          '/projects/cove/3-how-it-works.webp',
          '/projects/cove/4-sign-in.webp'
        ],
        'fullstack', true, 2
      ),

      (
        'SoloSafe',
        'Security',
        'Personal vault for passwords, cards, ID documents, notes, photos and files. Vault items are encrypted in the browser with AES-256-GCM before they are stored, and the vault keeps working offline.',
        array[
          'Items are encrypted in the browser with AES-256-GCM under a per-user data key, which the server stores wrapped with a PBKDF2-derived key.',
          'Lists render from an encrypted IndexedDB mirror, and offline edits queue in a coalescing outbox whose client-chosen IDs make retries idempotent.',
          'The proxy tells an unreachable auth server apart from a rejected token, returning a 503 that the service worker answers with the cached vault.',
          'Storage quota is reserved atomically in Postgres before each Backblaze B2 upload and released on failure, so concurrent saves can''t overshoot it.'
        ],
        array['Next.js', 'Supabase', 'PostgreSQL', 'Web Crypto API', 'Backblaze B2', 'Tailwind CSS'],
        'https://solosafe.codeflyx.online/',
        null,
        array[
          '/projects/solosafe/1-home.webp',
          '/projects/solosafe/2-vault.webp',
          '/projects/solosafe/3-security.webp',
          '/projects/solosafe/4-sign-in.webp'
        ],
        'fullstack', true, 3
      ),

      (
        'QR Studio',
        'PWA',
        'Free QR code generator and scanner: 9 content types, custom colours, shapes, logos and 26 frames, exported as PNG, SVG, JPG or PDF. An installable PWA that works offline, with scanning done on the device.',
        array[
          'Saved codes need no accounts: each browser sends a random 256-bit token, and Postgres row-level security only exposes rows matching its SHA-256 hash.',
          'Exports PNG, JPG, SVG and print-ready PDF entirely in the browser, embedding frame fonts as base64 WOFF2 and writing the PDF by hand without a library.',
          'A live scan-ability check combines WCAG contrast with logo coverage versus error-correction recovery, and blocks downloads below a 2:1 contrast ratio.',
          'A hand-written service worker precaches every page by crawling its scripts and stylesheets for lazy-loaded chunks, so the whole app works offline.'
        ],
        array['Next.js', 'Tailwind CSS', 'Supabase', 'PWA'],
        'https://qr.codeflyx.online/',
        null,
        array[
          '/projects/qr/1-home.webp',
          '/projects/qr/2-generator.webp',
          '/projects/qr/3-design.webp',
          '/projects/qr/4-features.webp'
        ],
        'fullstack', true, 4
      );

  end if;
end $$;
