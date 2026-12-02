// ─────────────────────────────────────────────────────────────
// Single source of truth for the public site's content.
// Edit values here once — Navbar, Footer, Contact, Hero, About, and SEO
// metadata all read from this object (no more copy-pasted arrays).
// ─────────────────────────────────────────────────────────────

export const siteConfig = {
  name: 'Kashif Mehmood',
  role: 'Full Stack Developer',
  // Core stack shown next to the role in the hero
  stack: ['React', 'Next.js', 'Node.js'],
  url: process.env.NEXT_PUBLIC_SITE_URL || 'https://kashif.codeflyx.online',

  description:
    'Full stack developer building real-time web apps with React, Next.js, Node.js and PostgreSQL. Four live products. Open to junior roles and freelance work.',

  keywords: [
    'Kashif Mehmood',
    'Full Stack Developer',
    'Full Stack Developer Pakistan',
    'React Developer',
    'Next.js Developer',
    'Node.js Developer',
    'Real-time Web Apps',
    'WebRTC',
    'Supabase',
    'PostgreSQL',
    'Web Developer Pakistan',
  ],

  email: '0112kashif@gmail.com',
  phone: '+92 317 1640134',
  phoneRaw: '+923171640134',
  whatsapp: '923171640134',

  location: 'Bhakkar, Punjab, Pakistan',
  locationShort: 'Pakistan',
  education: 'BSSE',

  availability: 'Available for Junior Roles & Freelance',

  socials: {
    github: 'https://github.com/kashif4817',
    githubUser: '@kashif4817',
    linkedin: 'https://linkedin.com/in/kashif-mehmood-dev',
    linkedinUser: 'kashif-mehmood-dev',
  },
}

export const navLinks = [
  { label: 'Home', href: '#home' },
  { label: 'About', href: '#about' },
  { label: 'Projects', href: '#projects' },
  { label: 'Experience', href: '#experience' },
  { label: 'Skills', href: '#skills' },
  { label: 'Services', href: '#services' },
  { label: 'Contact', href: '#contact' },
]

export const stats = [
  { value: '1+', label: 'Yr Experience' },
  { value: '4', label: 'Live Products' },
  { value: '10+', label: 'Apps Built' },
  { value: '3 mo', label: 'Intern → Full-time' },
]
