-- ─────────────────────────────────────────────────────────────
-- 2026-12-03 · Replace the old projects with the real ones
-- Run in Supabase → SQL Editor → New query → Run,
-- AFTER the deploy that adds public/projects/* has gone live.
-- Safe to re-run: the delete matches fixed ids, and each insert
-- is skipped if a project with that title already exists.
-- ─────────────────────────────────────────────────────────────

begin;

-- 1. Remove the old projects
delete from public.projects
where id in (
  '34acf9f4-0f98-421d-af5d-7dc3a81cc609', -- Ecommerce Web App      (repo is private → GitHub link 404s)
  'd78dc6e2-c1fa-48e8-a80c-5530c86d1eff', -- Ecommerce Admin Panel  (repo is private → GitHub link 404s)
  '7b9e948c-9ebb-44c3-92a8-f8cc83ece612', -- BizPOS                 (company work → belongs in Experience)
  '1aa0d047-c015-44cc-abe3-db5b025ee093', -- Pixel Nest             (repo is on another account)
  'd7aa8d5f-dea1-4fce-9af7-fdcff7563808', -- PowerFit Gym           (repo is on another account)
  '20b5e169-4475-4dfc-9379-46b452c85d6e'  -- Glamour Haven          (repo is on another account)
);

-- 2. Add the real projects
--    github is null where the repo is private, so no GitHub button is shown.
insert into public.projects
  (title, badge, description, tech, link, github, images, category, featured, sort_order)
select v.*
from (values
  (
    'NexTalk',
    'Real-time',
    'Real-time team chat with channels, direct messages, voice notes and file sharing, plus anonymous temporary chats that self-destruct. React front end with its own Node.js, Express and Socket.IO back end.',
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
    'Personal vault for passwords, cards, ID documents, notes, photos and files. Everything is encrypted in the browser with AES-256-GCM before it is stored, with Google sign-in and a session-locked vault.',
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
  )
) as v(title, badge, description, tech, link, github, images, category, featured, sort_order)
where not exists (
  select 1 from public.projects p where p.title = v.title
);

commit;

-- Check: should list NexTalk, Cove, SoloSafe, QR Studio in that order
select sort_order, title, badge, github, cardinality(images) as images
from public.projects
order by sort_order;
