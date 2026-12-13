# Vendored Componentry components (offline copy)

Selected components copied from https://github.com/harshjdhv/componentry
(packages/ui/src/components) on 2026-12-13, so they can be used on an
intranet with no external web access. License: MIT, Copyright (c) 2026
Harsh Jadhav — see LICENSE in this folder. Keep the license with any copy.

| File | Effect | Extra dependencies |
|---|---|---|
| letter-cascade.tsx | Letters cascade in on hover/view | framer-motion |
| text-repel.tsx | Text repelled by the cursor | framer-motion |
| kinetic-text-reveal.tsx | Kinetic typography reveal | framer-motion |
| scroll-based-velocity.tsx | Scroll-velocity marquee text | framer-motion |
| magnet-lines.tsx | Grid of lines rotating toward cursor | framer-motion |
| matrix-rain.tsx | Matrix-style canvas rain | none (React only) |

Notes:
- Most files import `cn` from `@workspace/ui/lib/utils`. Change it to your
  project's cn utility (clsx + tailwind-merge), e.g. `@/lib/utils`.
- Components assume Tailwind CSS utility classes are available.
- Heavier upstream components (three.js / GSAP / lenis based) were not
  vendored to keep offline dependency weight low. Clone the upstream repo
  through GitHub if you need the full set.
