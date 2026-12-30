---
name: free-ui-resources
description: Free UI/UX component resources, offline-first. Vendored MIT React components live in vendor/componentry in this repo for intranet/offline use; Scrolltide, 21st.dev, and CodePen are external-only references. Use when building or polishing a website UI, looking for animated text, cursor, scroll-velocity, or canvas effects, or checking what component resources are available offline vs online.
---

# Free UI Resources (offline-first)

This skill is written for a restricted intranet where only GitHub is
reachable and skills are deployed locally for the Copilot agent on Windows.
Prefer the vendored offline components; treat external websites as
outside-work references only. See OFFLINE-DEPLOY.md in the repo root.

Source post: Himanshu Hingorani (@himanshubuildss) on X, 2026-12-12 —
https://x.com/himanshubuildss/status/2131772502326284402 (provenance only)

## Offline: vendored in this repo

`vendor/componentry/` contains selected MIT-licensed components copied from
github.com/harshjdhv/componentry (LICENSE included in that folder):

- letter-cascade.tsx — cascading letter animation (framer-motion)
- text-repel.tsx — cursor-repelled text (framer-motion)
- kinetic-text-reveal.tsx — kinetic typography reveal (framer-motion)
- scroll-based-velocity.tsx — scroll-velocity marquee (framer-motion)
- magnet-lines.tsx — cursor-tracking line grid (framer-motion)
- matrix-rain.tsx — Matrix canvas rain (React only)

To use one: copy the .tsx into the project, change the `cn` import from
`@workspace/ui/lib/utils` to the project's cn utility (clsx +
tailwind-merge), ensure Tailwind is set up, and check framer-motion is
available from the internal npm registry. Full table: vendor/componentry/README.md.

Need more components offline? Clone github.com/harshjdhv/componentry
directly through GitHub (MIT). Avoid its GSAP-based components
(image-trail, layered-stack) unless GSAP licensing is cleared.

## External only (not reachable from intranet)

- Scrolltide Components / Prompts — scrolltide.co: 200+ animated
  components with prompts and source; 600+ 3D/scroll prompts for
  Claude Code, v0, Cursor. Their library builds may be used in your
  own/client websites but must NOT be redistributed as templates/kits,
  so they are deliberately not vendored here. Their GitHub skill repos
  (scrolltide/ai-studio-skill, scrolltide/components-skill; instructions
  MIT) can be cloned through GitHub if policy allows.
- 21st.dev — community UI component library, browse/copy for free.
- motionin.design — motion/animation inspiration gallery
  (external only, added 2026-12-28 from @edosan_ai roundup).
- cta.gallery — call-to-action button/copy gallery; useful when a
  landing page's CTA wording/layout is the weak point (external only).
- shotreel.app — screenshot beautification tool for presentation
  shots (external only; check terms before commercial use).
- icons.koro-design.com — 8,000+ free SVG icons, customizable
  animation/color/stroke-width/corner radius, no registration,
  copy-paste code into HTML/Figma/Illustrator (external only,
  @korodesign). License/terms could not be verified 2026-12-28 —
  check the site's terms before commercial use or redistribution;
  do not vendor the icon set into this repo.
- CodePen Collections — codepen.io/collection, finished demos; check
  each pen's license before reuse.

## How to use

- Offline/intranet task → use vendor/componentry first; do not suggest
  opening external sites.
- Online task needing a full animated block or 3D/scroll site →
  Scrolltide; one React interaction → Componentry upstream; inspiration
  → 21st.dev / CodePen.
- Before shipping: verify current license/terms, trim unused code, and
  test performance and reduced-motion behavior.

## External design references (added 2026-12-30, external only)

Provenance: Diko (@Diko6677) X roundup 2026-12-29 and Himanshu
Hingorani (@himanshubuildss) X post 2026-12-29. Original wording;
nothing below is vendored. Link availability was disputed in replies
to the Diko post and licences were not verified on 2026-12-30 —
verify each link and licence before use, and do not redistribute
assets from these sources into this repo.

- Fonts to evaluate outside the intranet: Maple Mono (monospace with
  CJK-friendly feel), Mona Sans, Departure Mono. Check each font's
  licence and CJK coverage before shipping; intranet use needs the
  font files brought in through an approved route.
- Colour systems: Flexoki (warm, paper-like palette) and Spectral.js
  (spectral colour mixing) as starting points when a palette feels
  generic; record chosen tokens in the project design contract
  instead of depending on the site at runtime.
- Icons/emoji/patterns: Fluent Emoji, Morphicons, Pattern Craft.
  Treat as reference/inspiration only until licence terms for
  commercial use and redistribution are confirmed.
- navbar.gallery — navigation-bar inspiration gallery (external
  only). Use for layout patterns, not copied code.
- styles.refero.design — real-product design-style references
  (external only). Extract principles (spacing, type scale, colour
  roles) rather than copying brand assets.
- scrolltide.co and cta.gallery are already listed above; do not
  duplicate them.

## External design libraries (added 2026-12-31, external only)

Provenance: Midudu (@Miduowa) X post 2026-12-30 roundup of
open-source design libraries. Original wording; nothing vendored.
Licences not verified on 2026-12-31 — verify each licence and
package availability before use; external only, not reachable
from the intranet, and npm packages do not travel with this repo.

- Taste Skill — design-taste guidance for agents, aimed at
  avoiding generic template-looking output. Use as a checklist
  source outside the intranet; extract principles into the
  project design contract rather than depending on it at runtime.
- Chroma.js — colour manipulation library; derive a full palette
  (tints, shades, contrast pairs) from one seed colour instead of
  hand-picking unrelated hues. Record final tokens in the design
  contract; intranet use needs the package via approved registry.
- Paper Shaders — liquid/gradient shader effects for hero
  backgrounds. Treat as external inspiration; check performance
  cost and licence before shipping, and provide a static fallback.
- Emil Design Engineering — micro-interaction craft references
  (hover, press, transition timing). Borrow timing/easing
  principles; do not copy assets without licence confirmation.
- Motion — spring-based animation library. Prefer transform/
  opacity springs over layout animation; verify bundle size and
  intranet package availability before adopting.
