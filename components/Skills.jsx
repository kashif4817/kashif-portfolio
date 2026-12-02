'use client'
import {
  SiJavascript, SiTypescript, SiReact, SiNextdotjs, SiNodedotjs, SiExpress,
  SiPostgresql, SiSupabase, SiSocketdotio, SiWebrtc, SiTailwindcss, SiMongodb, SiGithub,
} from 'react-icons/si'
import { TbApi, TbBrandReactNative } from 'react-icons/tb'
import SectionHeading from './fx/SectionHeading'
import Marquee from './fx/Marquee'

// Brands whose official colour is black/near-black use the light neutrals so they stay visible.
const skills = [
  { name: 'JavaScript', icon: <SiJavascript />, color: '#F7DF1E' },
  { name: 'TypeScript', icon: <SiTypescript />, color: '#3178C6' },
  { name: 'React', icon: <SiReact />, color: '#61DAFB' },
  { name: 'Next.js', icon: <SiNextdotjs />, color: '#e8e8e4' },
  { name: 'Node.js', icon: <SiNodedotjs />, color: '#339933' },
  { name: 'Express', icon: <SiExpress />, color: '#b5b5af' },
  { name: 'PostgreSQL', icon: <SiPostgresql />, color: '#4169E1' },
  { name: 'Supabase', icon: <SiSupabase />, color: '#3ECF8E' },
  { name: 'Socket.IO', icon: <SiSocketdotio />, color: '#e8e8e4' },
  { name: 'WebRTC', icon: <SiWebrtc />, color: '#b5b5af' },
  { name: 'Tailwind CSS', icon: <SiTailwindcss />, color: '#38BDF8' },
  { name: 'REST APIs', icon: <TbApi />, color: '#3B82F6' },
  { name: 'React Native', icon: <TbBrandReactNative />, color: '#61DAFB' },
  { name: 'MongoDB', icon: <SiMongodb />, color: '#47A248' },
  { name: 'Git & GitHub', icon: <SiGithub />, color: '#e8e8e4' },
]

function SkillItem({ skill }) {
  return (
    <span className="flex items-center gap-4 px-6 md:gap-6 md:px-10">
      <span className="text-3xl md:text-5xl" style={{ color: skill.color }} aria-hidden="true">
        {skill.icon}
      </span>
      <span className="font-display text-4xl font-bold uppercase leading-none text-paper/90 md:text-6xl">
        {skill.name}
      </span>
      <span className="pl-6 text-lg text-acid md:pl-10" aria-hidden="true">✦</span>
    </span>
  )
}

export default function Skills() {
  const half = Math.ceil(skills.length / 2)
  const rowOne = skills.slice(0, half)
  const rowTwo = skills.slice(half)

  return (
    <section id="skills" className="border-t border-line bg-ink py-24 md:py-36">
      <div className="mx-auto max-w-[92rem] px-5 sm:px-10">
        <SectionHeading index="04" label="Skills" title="What I work with" />
      </div>

      <div className="mt-16 border-y border-line py-8 md:py-10">
        <Marquee duration={36}>
          {rowOne.map((s) => (
            <SkillItem key={s.name} skill={s} />
          ))}
        </Marquee>
        <div className="mt-8 md:mt-10">
          <Marquee duration={36} reverse>
            {rowTwo.map((s) => (
              <SkillItem key={s.name} skill={s} />
            ))}
          </Marquee>
        </div>
      </div>
    </section>
  )
}
