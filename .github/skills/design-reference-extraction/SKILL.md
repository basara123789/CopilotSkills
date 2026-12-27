---
name: design-reference-extraction
description: Extract usable design specs (layout, color tokens, type scale, spacing, radius/shadow, CTA and footer structure) from design references or screenshots, record them as a DESIGN.md contract, train taste by hands-on imitation (copy-study) before original work, and audit the result against "AI-looking website" anti-patterns. Fully offline: the methodology, template, and checklists are self-contained; the five reference sites listed at the end are external-only provenance and must never be copied into this repo. Use when a page looks generic/AI-generated, when the user supplies a reference screenshot or site to learn from, or before starting a new landing page, CTA section, or footer.
---

# Design Reference Extraction (offline)

AI-built websites are recognizable within seconds: the same gradient, the
same rounded cards, the same layout. The fix is not telling the AI "make it
more premium" — it is giving it a concrete design contract extracted from a
real reference, then auditing the output against the anti-patterns below.

This skill is written for a restricted intranet where only GitHub is
reachable and skills are deployed locally for the Copilot agent on Windows.
Everything needed to apply the method is in this file. The reference sites
in the last section are outside-work inspiration only; their content is
license-restricted and must not be copied into this repo or into a project.

Source post: Kai Good (@kaigooddev) on X, 2026-12-15 —
https://x.com/kaigooddev/status/2132707958719172798 (provenance only;
the methodology below is original, written for this repo)

## 1. Why AI sites look AI-made: anti-patterns

Check every generated page against this list. Each item is a default the
model falls back to when no design contract constrains it.

- **Purple/indigo gradient everything** — hero background, buttons, and
  headings all share one blue-to-purple gradient. Real brands rarely do this.
- **Rounded-2xl on everything** — cards, buttons, inputs, and images all get
  the same large radius, flattening the corner hierarchy.
- **Three identical feature cards** — icon + title + two lines, repeated,
  usually with generic line icons in tinted circles.
- **Centered hero formula** — small badge pill, huge centered headline with
  one gradient word, gray subtext, two buttons (solid + outline), then a
  screenshot in a browser-chrome frame.
- **Uniform generous padding** — every section gets the same large vertical
  padding, so nothing has rhythm or emphasis.
- **Gray text on white, one accent** — body text is always the same gray,
  headings near-black, links and buttons one saturated accent color.
- **Stock-photo or abstract-blob imagery** — decorative images that carry no
  product information.
- **Placeholder-flavored copy** — "Supercharge your workflow", "Unlock the
  power of...", feature names that could belong to any product.
- **Shadow soup** — soft drop shadows on every card instead of borders or
  background contrast to separate surfaces.
- **Footer as an afterthought** — four link columns of invented pages plus a
  copyright line, unrelated to the site's real structure.

One or two of these can be a legitimate choice. Five or more together is the
AI look. The remedy is a spec, not adjectives.

## 2. Extracting a spec from a reference

Given a reference (screenshot, saved page, or a site the user describes),
extract decisions, not pixels. Work through these layers in order and write
each answer down; "looks clean" is not an answer, a number or a rule is.

### Layout structure
- Content max-width and side margins (e.g. 1200px, 24px gutters).
- Grid: column count, gap size, whether sections are full-bleed or contained.
- Section order and each section's job (one job per section).
- Alignment: left-aligned vs centered; where asymmetry is used deliberately.
- Density: how much whitespace vs content per screen; where it tightens.

### Color tokens
- Background, surface, border, text-primary, text-secondary — as hex values.
- The one brand/accent color and exactly where it is allowed (primary CTA
  only? links? highlights?).
- How many colors total. Most strong references use 4–6, not 12.
- Dark sections: where they appear and what changes (text, borders, CTA).

### Type hierarchy
- Font families for display vs body vs mono; weights actually used.
- Scale: hero / h1 / h2 / body / small sizes and line-heights, as a ratio
  (e.g. 56/40/28/16/14), not one-off sizes.
- Letter-spacing on headings (tight) vs labels/eyebrows (wide, uppercase).
- Max line length for body text (roughly 60–75 characters).

### Spacing system
- Base unit (4px or 8px) and the steps actually used (8/16/24/48/96...).
- Section padding rhythm: which sections get more air and why.
- Component-internal padding vs gap between components.

### Radius, borders, shadows
- Radius per element class (buttons vs cards vs inputs vs images) — they
  should differ on purpose.
- Separation method: 1px borders, background tint change, or shadow.
  Pick one primary method; shadows are the last resort.
- If shadows exist: offset, blur, opacity — usually smaller and tighter
  than the AI default.

### CTA design
- Primary CTA: shape, size, label style (verb + object, e.g. "Start free
  trial", not "Get Started" alone), and what sits next to it (secondary
  action, reassurance text, price hint).
- How many primary CTAs per screen — usually one.
- Hover/active/focus states: what visibly changes.
- Placement logic: after which argument does the CTA appear?

### Footer structure
- Column logic: grouped by user intent (Product / Company / Resources /
  Legal) with real pages only.
- What else lives there: logo + one-line positioning, newsletter field,
  social icons, language/region selector, status indicator.
- Visual treatment: same background as page or a deliberate dark band;
  type size drop; spacing above the footer.

## 3. Record it as DESIGN.md

Before writing code, save the extraction as `DESIGN.md` in the project root
and treat it as the contract for every page. Template (fill every line;
delete lines that do not apply rather than leaving them vague):

```markdown
# Design contract — <project>

Reference: <what was studied, in own words; no copied assets or text>
Mood in three words: <e.g. dense, technical, calm>

## Layout
- Max width / gutters: 1200px / 24px
- Grid: 12 col, 24px gap; sections contained except <...>
- Alignment: left; hero asymmetric (text 7 col, visual 5 col)

## Color tokens
- bg: #......  surface: #......  border: #......
- text: #......  text-secondary: #......
- accent: #...... — allowed only for: primary CTA, active states
- dark band: bg #......, text #......

## Type
- Display: <font>, 700, tracking -0.02em
- Body: <font>, 400/500, line-height 1.6, max 68ch
- Scale: 56 / 40 / 28 / 20 / 16 / 14

## Spacing
- Base 8px; steps 8/16/24/48/96; section padding 96 desktop, 64 mobile

## Shape & separation
- Radius: buttons 8, cards 12, inputs 8, images 16
- Separation: 1px borders first; shadow only on floating elements

## CTA
- Primary: <shape/size/label rule>; one per screen
- Secondary: text link with arrow; reassurance line under primary

## Footer
- Columns: <groups with real pages>; dark band; newsletter <yes/no>

## Reject list (project-specific anti-patterns)
- No purple gradients; no icon-in-circle feature cards; ...
```

Rules for using the contract:
- Tokens become CSS variables / Tailwind theme values first; components
  reference tokens, never raw hex values scattered in markup.
- If a new page needs a value not in the contract, extend the contract
  deliberately instead of inventing a one-off.
- The reject list is binding: when output drifts toward a listed pattern,
  redo that section rather than decorating it.

## 4. Offline workflow (no external sites)

The intranet cannot reach the reference sites, and that is fine — the
method does not need them:

1. **User-supplied screenshots** — ask the user to bring screenshots from
   outside work (a site they like, a competitor, a footer/CTA they admire).
   Extract the spec from the image using section 2; estimate sizes as
   ratios when exact pixels are unknown, and say which values are estimated.
2. **Built-in principles when there is no reference** — pick a direction
   from constraints instead of defaults: content type (dense tool vs
   marketing page), brand colors if any, one deliberate layout choice
   (asymmetric hero, editorial left-aligned type, dark band rhythm), then
   write the DESIGN.md contract from those choices before coding.
3. **Vary one axis at a time** — if the result still looks generic, change
   exactly one of: type scale ratio, alignment, density, separation method,
   accent usage. Changing everything at once loses what was working.
4. **Real content early** — replace placeholder copy with the project's real
   words and numbers before judging the design; generic copy makes even a
   good layout look AI-made.

Never suggest opening the external sites from the intranet, and never paste
their prompts, code, shaders, screenshots, or DESIGN.md files into the
project — see the licensing note below.

## 5. Applying to a project: steps and acceptance check

Steps:
0. If output keeps coming out generic, run one imitation-training loop
   first (section 6) so the contract carries learned parameters, not
   guesses.
1. Extract or decide the contract (sections 2–4) and save `DESIGN.md`.
2. Implement tokens (CSS variables / theme) before components.
3. Build one representative section (hero or the densest screen) and check
   it against the contract before rolling the style across pages.
4. Build CTA and footer from the contract's CTA/footer rules, with real
   links and labels.
5. Run the acceptance check below; fix failures by adjusting the contract
   or the section, not by adding decoration.

Acceptance checklist:
- [ ] No more than two anti-patterns from section 1 are present, and each
      present one is a deliberate, contract-recorded choice.
- [ ] Every color, radius, and spacing value on the page exists in
      DESIGN.md; no one-off values in markup.
- [ ] Accent color appears only where the contract allows it.
- [ ] Type scale follows the contract ratio; body lines stay within the
      max line length.
- [ ] Exactly one primary CTA per screen; its label is verb + object.
- [ ] Footer links are real pages grouped by intent; no invented columns.
- [ ] Separation is primarily borders/background, not shadow on everything.
- [ ] Copy is real project content, no "supercharge/unlock" filler.
- [ ] Mobile: hierarchy, CTA visibility, and footer grouping still hold at
      375px width; tap targets at least 44px.
- [ ] Focus states visible; text contrast at least 4.5:1 for body text.

## 6. Imitation training (copy-study): learn the feel by rebuilding

Extracting a spec (sections 2–3) teaches decisions on paper. It does not by
itself teach taste. Telling an AI "make it prettier / more premium" fails
for the same reason it fails with a junior designer: there is no internal
reference for what "good" feels like. The fix is the way humans learn
design — study genuinely good work, recreate it by hand, compare, repeat.
Accumulation, no shortcut. Run this loop before original work whenever the
output keeps coming out generic, or as deliberate practice:

**看 → 拆 → 臨摹復刻 → 對照差異 → 抽成感覺/參數 → 原創套用**
(look → dissect → recreate → diff → distill into feel/parameters → apply
originally)

1. **看 Look.** Pick one reference that is unambiguously good at the thing
   you are weak at (one hero, one pricing table, one footer — not a whole
   site). Offline, the reference is a user-supplied screenshot or a file
   already in the repo/project; external design sites are inspiration and
   provenance only, never a required step (section 7).
2. **拆 Dissect.** Extract the spec with section 2, but write predictions
   before measuring: guess the spacing step, type ratio, and accent share
   first, then check. The gap between guess and reality is the lesson.
3. **臨摹復刻 Recreate.** Rebuild the reference section by hand in code
   (HTML/CSS, React, Three.js/WebGL, canvas — whatever the target medium
   is) until it is visually close. Use placeholder text of the same length
   and gray boxes for images; do not lift the original assets, copy, logo,
   or branding. The point is the hand-feel of the values: how much
   whitespace actually is 96px, how quiet a 1px border is next to a shadow.
   Timebox it (30–60 minutes); a rough-but-honest rebuild teaches more than
   a pixel-perfect trace.
4. **對照差異 Diff.** Put rebuild and reference side by side at the same
   width and answer, in writing:
   - Where does the eye land first in each? Same place, or not?
   - Which spacing values did I shrink or inflate versus the reference?
   - Is my type hierarchy as decisive (size/weight jumps), or mushier?
   - How much of the surface is accent color in each (estimate %)?
   - What separates surfaces in each: border, background, shadow, space?
   - What did the reference leave out that I added (decoration, badges,
     extra buttons)? Restraint is usually the biggest gap.
   Fix the three largest differences and diff once more. Stop there.
5. **抽成感覺/參數 Distill.** Convert what the hands learned into the
   DESIGN.md contract: not "airy" but "section padding 96/64, body column
   65ch, accent ≤5% of surface, radius 8/12 only". Also write one sentence
   of feel in plain words ("editorial and quiet; type does the work") —
   parameters without the sentence drift, the sentence without parameters
   is a vibe.
6. **原創套用 Apply originally.** Now design the real project from the
   contract with real content and a different layout skeleton. If the
   result still resembles the reference more than the brief, change the
   skeleton (alignment, density, or separation method) — keep the learned
   parameters, drop the borrowed composition.

### What to measure while imitating

Record numbers, not impressions, for each copy-study:

- **Spacing scale** — base step (4/8px?), section padding, gap rhythm;
  note where the reference breaks its own scale for emphasis.
- **Type scale** — sizes and ratio (1.2/1.25/1.333?), weights actually
  used, line-height per level, max line length, letter-spacing on caps.
- **Color ratios** — background/surface/text/accent shares (e.g. 70/20/9/1);
  how many hues total; where saturation is allowed to be high.
- **Whitespace** — empty share of the viewport; distance from headline to
  CTA; what the whitespace is protecting (focus) vs. merely padding.
- **Radius & separation** — radius per component class, border color/width,
  shadow count (often zero), background-band rhythm.
- **Motion timing** — duration and easing of reveals/hovers, stagger step,
  what does *not* move. (Pair with the motion-ui-components skill.)

### Copy-study exercise template

```markdown
# Copy-study — <reference name/date>
- Target weakness: <e.g. hero hierarchy / footer structure / density>
- Reference: <screenshot file in repo; external source as provenance only>
- Predictions before measuring: spacing __, type ratio __, accent __%
- Measured: spacing __, type __, colors __, radius __, motion __
- Rebuild: <file/branch>, time spent __, medium <CSS/React/Three.js>
- Top 3 diffs found: 1. __ 2. __ 3. __  (fixed? y/n)
- Distilled into DESIGN.md: <parameter changes + one feel sentence>
- Original application: <project/section>, skeleton changed how: __
```

### Acceptance criteria for the loop

- [ ] Rebuild exists as runnable code, not just notes about the reference.
- [ ] Diff answers are written down; at least three concrete differences
      were found and addressed or consciously kept.
- [ ] DESIGN.md gained or changed at least three numeric parameters from
      the exercise, plus the one-sentence feel statement.
- [ ] The original application passes the section 5 checklist and does not
      reuse the reference's assets, copy, branding, or exact composition.
- [ ] One weakness per exercise; repeat with a new reference rather than
      polishing one imitation forever.

### Guardrails

- **Imitate to learn, never to ship.** The rebuild is a practice artifact.
  Shipping a near-copy of someone's design, assets, or branding is out —
  the deliverable is the distilled parameters and feel, applied to an
  original skeleton with real content.
- **License-restricted references stay external-only** (section 7): study
  from a screenshot the user brought; do not vendor, scrape, or paste
  their prompts, code, shaders, or design files into the repo or project.
- **Offline by default.** The loop must run from screenshots/files already
  on hand. If no reference is available, copy-study a well-known layout
  archetype from memory (editorial article, dense dashboard, pricing
  table) and say that is what you did.
- **Numbers over adjectives.** If a lesson cannot be stated as a value, a
  ratio, or a rule, it has not been learned yet — go back to the diff.

## 7. Provenance and external-only references

The five sites below inspired this skill (via the X post cited at the top).
They are **external only**: unreachable from the intranet, listed here as
provenance and for outside-work browsing. Their terms prohibit copying
their content into a repo, so do not vendor, scrape, or paste their
prompts, code, shaders, screenshots, or design files here or into projects.

- scrolltide.co — prompt/template store for cinematic sites; paid,
  redistribution prohibited. (Also covered in the free-ui-resources skill.)
- scrollshaders.com — WebGL shader backgrounds; paid, redistribution and
  AI-training use prohibited.
- footer.design — free gallery of real website footers for inspiration;
  screenshots belong to the original sites.
- cta.gallery — free gallery of real call-to-action designs; screenshots
  belong to the original sites, inspiration only.
- styles.refero.design — database of DESIGN.md files extracted from real
  sites; terms prohibit redistribution and systematic extraction. Study the
  format idea (which section 3 implements originally), do not copy files.

If a future resource's license clearly permits redistribution (e.g. MIT),
vendor it with its license file beside it, following the pattern in
vendor/componentry. When in doubt, keep it external-only.

## 8. Pre-delivery critique: review your own output before shipping

Extracting a spec (sections 2–3) prevents generic output; this section is
the second pass — critiquing the finished page the way a design reviewer
would, before the user sees it. Run it as a separate pass with fresh eyes:
screenshot the result, then score each item pass/fix. Do not grade from the
code you just wrote; grade what is on screen.

### 8.1 Critique checklist (fix anything that fails)

- **Hierarchy in 3 seconds** — squint test: can you name the one primary
  element, the secondary, and the action? If everything shouts, nothing does.
- **Type scale discipline** — count distinct font sizes/weights on screen.
  More than ~5 sizes or 3 weights usually means drift from the contract.
- **Spacing rhythm** — gaps should come from the spacing scale in DESIGN.md,
  not ad-hoc values. Check section padding varies with emphasis.
- **Color budget** — accent color appears where the contract says and
  nowhere else; count accent uses per viewport (rule of thumb: ≤3).
- **Radius/shadow hierarchy** — corners and elevation differ by component
  rank (section 1 anti-patterns); identical radius everywhere = fail.
- **Alignment audit** — left edges line up on a grid; stray 2–4px offsets
  are the most common "something feels off" cause.
- **Empty/loading/error states** — designed, not default browser text.
- **Anti-pattern sweep** — re-run section 1's list against the screenshot;
  5+ hits means it still reads as AI-made, go back to the contract.

### 8.2 Brand-consistency check

- Every screen uses the same tokens (color, type, radius, spacing) — grep
  the code for hard-coded hex/px values that bypass the token file.
- Voice: headings, buttons, and empty states sound like one author; no
  lorem-ipsum tone, no generic "Welcome to our platform" copy.
- Imagery: one illustration/photo style across the page; mixed stock styles
  break brand faster than any color mistake.
- The logo/wordmark treatment is identical everywhere (size, clear space,
  never recolored ad hoc).

### 8.3 Motion polish checkpoints

- Every animation has a job (feedback, orientation, emphasis); decorative
  motion that repeats forever gets cut or calmed.
- Durations cluster in a small set (e.g. 150/250/400ms) with one easing
  family; random durations feel broken even when each looks fine alone.
- Entrances stagger by 20–50ms, exits are faster than entrances.
- Hover/press states respond within ~100ms; nothing waits for animation
  end before accepting the next input.
- `prefers-reduced-motion` is honored; layout never shifts because of motion.

Provenance: distilled originally from the design-skill roundup by
@JasperDai999 on X, 2026-12-26 (impeccable-style critique/audit,
hallmark-style brand consistency, emilkowalski-style motion polish).
Licenses checked 2026-12-27 in each repo: pbakaus/impeccable Apache-2.0,
Nutlope/hallmark MIT, emilkowalski/skills MIT, Leonxlnx/taste-skill MIT,
Dammyjay93/interface-design MIT, zanwei/design-dna MIT. Nothing is
vendored or copied; this checklist is original wording. The remaining
items from that roundup (anthropic-frontend-design, apple-hig-skills,
ux-design-skill) were not license-verified here — treat as external-only
reference, do not copy their text into this repo.

## 9. Art-style prompt taxonomy (for image generation and game art)

"Draw it cuter / more premium" fails the same way vague UI prompts do.
Specify style on independent axes instead; changing one axis at a time is
also how you diagnose why a generation looks wrong.

| Axis | Examples (pick one per axis) |
|---|---|
| Medium | watercolor, gouache, pixel art, voxel, embroidery, ASCII, ink, cel shading, soft 3D render |
| Line | no outline / thin uniform / thick tapered / sketchy double-line |
| Color | pastel low-saturation, candy saturated, muted earthy, monochrome + one accent |
| Era / genre | 90s anime, picture-book, retro game sprite, editorial illustration |
| Rendering depth | flat, soft shadow, layered parallax depth, slight top-down with thickness |
| Texture | paper grain, halftone dots, clean vector, felt/fabric |

Rules:
- Write the style block once, reuse verbatim across a set (same discipline
  as the identity-lock block in ai-video-director); vary only subject/pose.
- For an existing IP or mascot, axes describe rendering only — species,
  eyes, and silhouette come from reference images, never from style words.
- Diagnose drift by axis: "too flat" = rendering depth, "too candy" =
  color saturation, "too vector" = texture + line. Fix one axis per retry.
- Keep a small local style table per project (axis → chosen value →
  example image) so the next session reproduces the look offline.

External-only generators from the source roundup (@awe0_io on X,
2026-12-27; licenses not verified, do not vendor): anima-style-system
(style table), gpt-image-style-prompts (text-to-image style prompts),
image2-sketch / illustration-sketch (sketch conversion), pixel-art-maker,
voxel-art-maker, embroidery-style-maker, ascii-art-generator. Use them
outside work for exploration; bring back only the axis values you chose.
