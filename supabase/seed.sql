-- ─────────────────────────────────────────────────────────────
-- Portfolio: seed projects
-- Run AFTER schema.sql.
-- Safe to re-run — skipped if the projects table already has rows.
-- Images live in public/projects/<project>/ and are served from the site.
-- github is null where the repo is private, so no GitHub button is shown.
-- ─────────────────────────────────────────────────────────────

do $$
begin
  if not exists (select 1 from public.projects limit 1) then

    insert into public.projects
      (title, badge, description, tech, link, github, images, category, featured, sort_order)
    values

      (
        'NexTalk',
        'Real-time',
        'Real-time team chat with channels, direct messages, voice notes and file sharing, plus anonymous temporary chats that self-destruct. React front end with its own Node.js, Express and Socket.IO back end.',
        ARRAY['React', 'Node.js', 'Express', 'Socket.IO', 'PostgreSQL', 'Supabase', 'Cloudinary', 'TanStack Query', 'Tailwind CSS'],
        'https://nextalk.codeflyx.online/',
        'https://github.com/kashif4817/nextalk-frontend',
        ARRAY[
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
        ARRAY['Next.js', 'WebRTC', 'Supabase Realtime', 'Cloudflare R2', 'Tailwind CSS'],
        'https://cove.codeflyx.online/',
        null,
        ARRAY[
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
        'Personal vault for passwords, cards, ID documents, notes, photos and files. Everything is encrypted in the browser with AES-256-GCM before it is stored, with Google sign-in and a session-locked vault.',
        ARRAY['Next.js', 'Supabase', 'PostgreSQL', 'Web Crypto API', 'Backblaze B2', 'Tailwind CSS'],
        'https://solosafe.codeflyx.online/',
        null,
        ARRAY[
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
        ARRAY['Next.js', 'Tailwind CSS', 'Supabase', 'PWA'],
        'https://qr.codeflyx.online/',
        null,
        ARRAY[
          '/projects/qr/1-home.webp',
          '/projects/qr/2-generator.webp',
          '/projects/qr/3-design.webp',
          '/projects/qr/4-features.webp'
        ],
        'fullstack', true, 4
      );

  end if;
end $$;
