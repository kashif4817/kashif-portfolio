'use client'
import { useState } from 'react'
import Image from 'next/image'
import { ChevronLeft, ChevronRight } from 'lucide-react'

export function ProjectDetailGallery({ images, title }) {
  const [idx, setIdx] = useState(0)

  if (!images.length) return null

  const prev = () => setIdx((i) => (i - 1 + images.length) % images.length)
  const next = () => setIdx((i) => (i + 1) % images.length)

  return (
    <div className="space-y-3">
      {/* Main image: same frame as the home page cards. A 16:9 shot fills it
          exactly; a taller full-page shot shows its top and pans down on
          hover (see .shot-frame in globals.css). */}
      <div className="group shot-frame relative aspect-video w-full overflow-hidden rounded-md border border-line bg-ink-2">
        <Image
          key={images[idx]}
          src={images[idx]}
          alt={`${title} — image ${idx + 1}`}
          width={1600}
          height={2844}
          sizes="(min-width: 1472px) 910px, (min-width: 1024px) 62vw, 92vw"
          className="shot-img absolute left-0 top-0 h-auto min-h-full w-full object-cover object-top"
          priority
        />

        {images.length > 1 && (
          <>
            <button
              onClick={prev}
              className="absolute left-3 top-1/2 -translate-y-1/2 flex size-9 items-center justify-center rounded-full bg-ink/70 text-paper backdrop-blur-sm transition-colors hover:bg-acid hover:text-ink"
              aria-label="Previous image"
            >
              <ChevronLeft className="size-5" />
            </button>
            <button
              onClick={next}
              className="absolute right-3 top-1/2 -translate-y-1/2 flex size-9 items-center justify-center rounded-full bg-ink/70 text-paper backdrop-blur-sm transition-colors hover:bg-acid hover:text-ink"
              aria-label="Next image"
            >
              <ChevronRight className="size-5" />
            </button>
            <span className="absolute bottom-3 right-3 rounded-full bg-ink/70 px-3 py-1 font-mono text-[10px] uppercase tracking-[0.15em] text-paper backdrop-blur-sm">
              {idx + 1} / {images.length}
            </span>
          </>
        )}
      </div>

      {/* Thumbnails */}
      {images.length > 1 && (
        <div className="flex gap-2 overflow-x-auto pb-1 [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
          {images.map((src, i) => (
            <button
              key={src + i}
              onClick={() => setIdx(i)}
              aria-label={`Show image ${i + 1}`}
              aria-current={i === idx}
              className={`relative aspect-video w-24 shrink-0 overflow-hidden rounded-md border-2 transition-all ${
                i === idx
                  ? 'border-acid opacity-100'
                  : 'border-line opacity-50 hover:opacity-80'
              }`}
            >
              {/* quality 60: smaller files, and a fallback URL that differs from
                  the main image's, which Next's dev LCP check otherwise mixes up */}
              <Image src={src} alt="" fill sizes="96px" quality={60} className="object-cover object-top" />
            </button>
          ))}
        </div>
      )}
    </div>
  )
}
