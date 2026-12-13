---
name: game-feel
description: Improve the game feel (juice) of small AI-built games with 12 concrete, copy-pasteable instructions covering feedback, controls, and pacing. Use when a game plays correctly but feels flat, stiff, or unrewarding, or when polishing hit feedback, jumping, movement, difficulty pacing, or restart flow.
---

# Game Feel

AI-built mini games often have correct mechanics but feel bad to play: hits land with no sensation, jumps feel stiff, and one death kills the urge to retry. The fix is usually not more mechanics — it is game feel, spelled out detail by detail for the AI. Apply the checklist below; each item includes a one-line instruction you can paste directly to a coding AI.

Source: AI 产品普洱 (@linlin454136) on X, 2026-12-13 — https://x.com/linlin454136/status/2131879518587736152
Imported 2026-12-13. Summary in own words; check the original post for the author's demos.

## Feedback

1. **Hit-stop** — Freeze the game briefly on impact so hits register.
   > When the player hits an enemy, freeze the whole scene for 50 milliseconds before continuing.
2. **Screen shake** — Shake lightly on damage or explosions.
   > When the player takes damage or something explodes, shake the screen lightly for 0.2 seconds.
3. **Flash and particles** — Enemies flash white for one frame and burst into fragments when hit.
   > When an enemy is hit, flash it white for one frame and emit small particles/fragments.
4. **Floating score** — Score numbers pop in place, float up, then fade out.
   > When points are scored, show the number at that spot, pop it in, float it upward, and fade it out.

## Controls

5. **Acceleration and deceleration** — Movement should ease in and out, not run at constant speed.
   > Give movement acceleration and deceleration instead of constant speed, so starting and stopping feel smooth.
6. **Squash and stretch** — Stretch the character when jumping, squash on landing.
   > Stretch the character vertically when it jumps and squash it flat when it lands.
7. **Coyote time** — Allow jumping briefly after leaving a platform edge.
   > Allow the player to still jump within 0.1 seconds after walking off a platform edge.
8. **Forgiving hitbox** — Make the player's damage hitbox smaller than the sprite.
   > Make the player's hitbox for taking damage one size smaller than the visible sprite, so near-misses feel fair.

## Pacing

9. **Instant restart** — One key restarts immediately after failure; never send the player back to the main menu.
   > After failure, let one key/button restart instantly in place instead of returning to the main menu.
10. **Gentle difficulty ramp** — Easy first 30 seconds, then slightly faster/harder every 10 seconds.
    > Keep the first 30 seconds easy, then increase speed/difficulty slightly every 10 seconds.
11. **Combo counter** — Show consecutive-hit combos, with bigger text as the combo grows.
    > Show a combo counter for consecutive hits, and make the text bigger as the combo increases.
12. **Near-miss score** — On the results screen, show how close the score was to the high score.
    > On the results screen, show the score, the high score, and how many points short the player was (e.g. 980 / best 1000, 20 points short).

## How to use

- When a game "works but isn't fun", walk this list before adding features; pick the items that match the complaint (flat hits → 1–4, stiff movement → 5–8, no urge to retry → 9–12).
- Paste the quoted line for each chosen item to the coding AI, one item at a time, and playtest after each change so effects don't stack into noise.
- Tune the numbers (50 ms, 0.2 s, 0.1 s) to the game; they are starting points, not constants.
- Respect reduced-motion settings: screen shake and flashing should be reducible or disableable.
