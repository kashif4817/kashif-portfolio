'use client'
import SectionHeading from './fx/SectionHeading'
import { Reveal } from './fx/Reveal'
import Magnetic from './fx/Magnetic'

const services = [
  {
    title: 'Full-stack web apps',
    desc: 'Next.js/React front ends with Node.js or Supabase back ends, from database schema to a deployed product.',
    tags: ['Next.js', 'React', 'Node.js', 'PostgreSQL'],
  },
  {
    title: 'Real-time features',
    desc: 'Live chat, video calls, presence and notifications with Socket.IO, WebRTC and Supabase Realtime.',
    tags: ['Socket.IO', 'WebRTC', 'Supabase Realtime'],
  },
  {
    title: 'APIs & back ends',
    desc: 'Secure REST APIs with authentication, validation and PostgreSQL.',
    tags: ['Node.js', 'Express', 'REST', 'PostgreSQL'],
  },
]

export default function Services() {
  return (
    <section id="services" className="border-t border-line bg-ink py-24 md:py-36">
      <div className="mx-auto max-w-[92rem] px-5 sm:px-10">
        <SectionHeading index="05" label="Services" title="What I can do for you" />

        <div className="mt-16">
          {services.map((s, i) => (
            <Reveal key={s.title} y={32}>
              <div className="group grid gap-3 border-t border-line py-8 last:border-b md:grid-cols-12 md:items-baseline md:gap-6 md:py-10">
                <span className="font-mono text-sm text-acid md:col-span-1">0{i + 1}</span>

                <h3 className="font-display text-2xl font-bold uppercase leading-tight text-paper transition-all duration-300 group-hover:translate-x-2 group-hover:text-acid md:col-span-5 md:text-3xl">
                  {s.title}
                  <span className="ml-3 inline-block opacity-0 transition-opacity duration-300 group-hover:opacity-100" aria-hidden="true">
                    ↗
                  </span>
                </h3>

                <div className="md:col-span-6">
                  <p className="max-w-xl text-sm leading-relaxed text-dim">{s.desc}</p>
                  <p className="mt-3 font-mono text-[11px] uppercase tracking-[0.15em] text-dim/70">
                    {s.tags.join(' · ')}
                  </p>
                </div>
              </div>
            </Reveal>
          ))}
        </div>

        <Reveal className="mt-16 flex flex-col items-center gap-5 text-center">
          <p className="font-mono text-xs uppercase tracking-[0.25em] text-dim">Need something built?</p>
          <Magnetic>
            <a
              href="#contact"
              className="inline-flex items-center gap-2 rounded-full bg-acid px-8 py-4 text-xs font-bold uppercase tracking-wide text-ink transition-transform hover:scale-[1.03]"
            >
              Get in touch ↗
            </a>
          </Magnetic>
        </Reveal>
      </div>
    </section>
  )
}
