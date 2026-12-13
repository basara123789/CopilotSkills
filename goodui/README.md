# GoodUI Free — offline component vault

Source: https://goodui.dev/ · License: https://goodui.dev/legal/license
Free blocks and the scheduler engine are MIT licensed (verified 2026-12-13);
Pro blocks are excluded and must never be vendored here.

## Vendored free components (offline-ready)

Synced 2026-12-13 with `scripts/sync_goodui_free.py`:

- `goodui/free/resource-timeline.json` — staff/rooms day timeline with drag,
  resize, conflicts, click-to-book. npm dependency: lucide-react.
  shadcn registry dependencies: avatar, badge, button, card, dialog, input,
  label (standard shadcn/ui components, expected in the target project).
- `goodui/free/scheduler.json` — scheduler engine (slotgrid core +
  scheduler component) that resource-timeline depends on. No npm deps.

Registry JSON contains the actual source in `files[].content`; extract the
TSX to the paths in `files[].path` (adjust `@/components/...` imports to the
project layout). npm packages are NOT bundled: offline, use already
installed dependencies or an internal registry.

## Adding more free items (online machine only)

Verify the item is listed free and MIT on goodui.dev, add it to
`goodui/free-allowlist.json` with evidence, then:

```bash
python scripts/sync_goodui_free.py --name <item>
git add goodui/free goodui/manifest.json goodui/free-allowlist.json
git commit -m "Vendor GoodUI free registry components"
git push
```

Never add Pro items, paid keys, or Pro source.
