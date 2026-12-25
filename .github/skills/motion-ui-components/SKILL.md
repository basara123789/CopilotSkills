---
name: motion-ui-components
description: Build polished animated UI/text components (split-text reveal, blur-in, shine sweep, marquee, magnetic hover, spotlight card, number ticker, border beam, aurora backdrop, text-generate effect, moving border, 3D card tilt, lamp glow, dock magnification, bento hover, dnd-kit drag-and-drop sortable lists) with original copy-pasteable React + CSS patterns that work offline, without fetching component libraries. Use when a page or panel needs high-end motion micro-interactions, animated headings, or lively cards/buttons, and when deciding whether an external component library is worth adding. Fully offline; library links at the end are provenance only.
---

# Motion UI Components (offline)

動畫元件庫（react-bits、Magic UI、motion-primitives 這類）賣的不是
程式碼，是「已經調好的手感」：easing、stagger 間隔、blur 量、
hover 回彈。手感可以自己寫，而且寫一次就懂。本 skill 給原創、
可直接貼上的 pattern，不需要連外網抓元件，也不需要新增套件。

本 skill 為 restricted intranet 設計：只有 GitHub 連得到外網，
skill 在 Windows 上離線部署給 Copilot agent。所有 pattern 只用
React + CSS（或專案已有的 framer-motion / Motion），不引入新依賴。

來源貼文（provenance only，pattern 為本 repo 原創）：
- 阿零 (@awe0_io) on X, 2026-12-20 — 8 個文字動效開源庫清單
- Ed · website.show (@edgrows) on X, 2026-12-21 — 13 個動畫 repo 清單
- Dario (@dariosolenne) on X, 2026-12-19 — 設計參考網站清單
- Isk真白 (@iskunzhenbai) on X, 2026-12-19 — 6 個 UI/動效元件庫清單
  （Aceternity UI、Cult UI、Animate UI 等，2026-12-21 補入）
- 阿零 (@awe0_io) on X, 2026-12-24 — 10 個現成 UI 元件 repo 清單
  （含 clauderic/dnd-kit，2026-12-25 補入 §14）

## 0. 先決定要不要加套件

- 專案已有 framer-motion / Motion：直接用它的 `motion` 元件 +
  本 skill 的參數，不要再加第二套動畫庫。
- 專案只有 React + CSS：用本 skill 的 CSS 版 pattern，零依賴。
- 只有在需要「整站大量現成元件、且外網可安裝」時才考慮元件庫；
  內網專案預設不加，因為 npm 套件不會跟著 repo 進內網。
- 一個畫面最多 1–2 種「主角動效」（標題 reveal、數字 ticker），
  其餘用安靜的 fade/translate。動效全開 = AI 味（見
  design-reference-extraction 的 anti-patterns）。

## 1. 手感參數（先抄這組，再微調）

| 用途 | duration | easing | 備註 |
|---|---|---|---|
| 文字逐字 reveal | 0.5–0.7s/字 | cubic-bezier(0.22,1,0.36,1) | stagger 0.02–0.04s |
| Blur-in 標題 | 0.8s | ease-out | blur 12px→0，同時 y 16→0 |
| Hover 上浮 | 0.25s | ease-out | translateY(-2px)，不要 scale 超過 1.02 |
| 按鈕按壓 | 0.1s | ease-out | scale 0.97，放開回彈 |
| 數字 ticker | 0.8–1.2s | easeOutExpo | 見 programmatic-video-numbers |
| Marquee 跑馬燈 | 20–40s/圈 | linear | hover 暫停 |
| 進場 fade-up | 0.6s | cubic-bezier(0.22,1,0.36,1) | y 24→0，stagger 0.08s |
| Aurora 背景漂移 | 18–30s/圈 | ease-in-out alternate | 透明度 ≤0.35，慢到幾乎無感 |
| Text-generate 逐詞 | 0.4s/詞 | ease-out | stagger 0.08–0.12s，blur 8px→0 |
| Moving border | 2.5–4s/圈 | linear | 只給主要 CTA 或載入狀態 |
| 3D card tilt | 0.3s 跟隨 | ease-out | rotate ≤8deg，離開 0.5s 回正 |
| Lamp glow 展開 | 0.8–1.2s | cubic-bezier(0.22,1,0.36,1) | 只在 hero 標題上方用一次 |
| Dock magnification | 0.2s | ease-out | 鄰居放大衰減 1.6/1.3/1.1 |

原則：進場快、退場更快；位移距離小（8–24px）；不要 bounce 過頭，
除非是遊戲化介面（那是 game-feel 的領域）。

## 2. Pattern：Split-text 逐字 reveal（CSS 版，零依賴）

```tsx
export function SplitReveal({ text }: { text: string }) {
  return (
    <span className="split-reveal" aria-label={text}>
      {[...text].map((ch, i) => (
        <span key={i} aria-hidden style={{ animationDelay: `${i * 0.03}s` }}>
          {ch === " " ? "\u00A0" : ch}
        </span>
      ))}
    </span>
  );
}
```

```css
.split-reveal > span {
  display: inline-block;
  opacity: 0;
  transform: translateY(0.35em);
  filter: blur(6px);
  animation: split-in 0.6s cubic-bezier(0.22, 1, 0.36, 1) forwards;
}
@keyframes split-in {
  to { opacity: 1; transform: none; filter: none; }
}
@media (prefers-reduced-motion: reduce) {
  .split-reveal > span { animation: none; opacity: 1; transform: none; filter: none; }
}
```

注意：中文逐字 stagger 間隔用 0.03–0.05s；整句超過 20 字改逐詞
或整行 blur-in，逐字會拖太久。`aria-label` 保證螢幕閱讀器讀整句。

## 3. Pattern：Shine sweep 光澤掃過（標題/按鈕）

```css
.shine {
  background: linear-gradient(110deg, currentColor 40%, #fff 50%, currentColor 60%);
  background-size: 200% 100%;
  -webkit-background-clip: text;
  background-clip: text;
  color: transparent;
  animation: shine-move 2.4s ease-in-out infinite;
}
@keyframes shine-move {
  0% { background-position: 120% 0; }
  60%, 100% { background-position: -80% 0; }
}
```

只用在主標題或主要 CTA；整頁都在閃 = 夜市招牌。深色底效果最好，
淺色底把中間色換成品牌色淺色版。

## 4. Pattern：Spotlight card（滑鼠跟隨光暈）

```tsx
export function SpotlightCard({ children }: { children: React.ReactNode }) {
  const ref = React.useRef<HTMLDivElement>(null);
  return (
    <div
      ref={ref}
      className="spotlight"
      onMouseMove={(e) => {
        const r = ref.current!.getBoundingClientRect();
        ref.current!.style.setProperty("--mx", `${e.clientX - r.left}px`);
        ref.current!.style.setProperty("--my", `${e.clientY - r.top}px`);
      }}
    >
      {children}
    </div>
  );
}
```

```css
.spotlight { position: relative; overflow: hidden; }
.spotlight::before {
  content: ""; position: absolute; inset: 0; pointer-events: none;
  background: radial-gradient(240px circle at var(--mx, 50%) var(--my, 50%),
    rgba(56, 189, 248, 0.14), transparent 70%);
  opacity: 0; transition: opacity 0.3s;
}
.spotlight:hover::before { opacity: 1; }
```

光暈色用品牌色 10–16% 透明度；不要用紫粉漸層（AI 味）。

## 5. Pattern：Marquee 無縫跑馬燈

```css
.marquee { overflow: hidden; mask-image: linear-gradient(90deg, transparent, #000 8%, #000 92%, transparent); }
.marquee-track { display: flex; gap: 2rem; width: max-content; animation: marquee 28s linear infinite; }
.marquee:hover .marquee-track { animation-play-state: paused; }
@keyframes marquee { to { transform: translateX(-50%); } }
```

內容複製兩份放進 track，translateX(-50%) 才無縫。速度以
「讀得完」為準：logo 牆 28s、文字條 20s。

## 6. Pattern：Magnetic hover（按鈕吸附游標）

```tsx
onMouseMove={(e) => {
  const r = e.currentTarget.getBoundingClientRect();
  const x = (e.clientX - r.left - r.width / 2) * 0.25;
  const y = (e.clientY - r.top - r.height / 2) * 0.25;
  e.currentTarget.style.transform = `translate(${x}px, ${y}px)`;
}}
onMouseLeave={(e) => { e.currentTarget.style.transform = ""; }}
```

位移係數 0.2–0.3，transition transform 0.2s ease-out。
只用在主要 CTA；觸控裝置自動無效，不需另外處理。

## 7. Pattern：Border beam（邊框流光）

```css
.beam { position: relative; border-radius: 16px; }
.beam::after {
  content: ""; position: absolute; inset: 0; border-radius: inherit;
  padding: 1px; pointer-events: none;
  background: conic-gradient(from var(--a, 0deg), transparent 0 75%, #38bdf8 88%, transparent 100%);
  -webkit-mask: linear-gradient(#000 0 0) content-box, linear-gradient(#000 0 0);
  -webkit-mask-composite: xor; mask-composite: exclude;
  animation: beam-spin 3.5s linear infinite;
}
@property --a { syntax: "<angle>"; initial-value: 0deg; inherits: false; }
@keyframes beam-spin { to { --a: 360deg; } }
```

用在「正在執行/載入中」的卡片最有意義（例如交易掃描中）；
靜態展示卡不要常駐流光，會搶注意力。

## 8. Pattern：Aurora backdrop（克制版極光背景）

Aceternity 類 hero 背景的原創簡化版。AI 味守則：單一品牌色系
（天藍→青），不用紫粉；透明度壓低；漂移慢到幾乎無感；文字區
永遠有實色底或足夠對比，背景只是氣氛不是主角。

```css
.aurora { position: relative; overflow: hidden; isolation: isolate; }
.aurora::before {
  content: ""; position: absolute; inset: -40%; z-index: -1;
  background:
    radial-gradient(38% 30% at 22% 30%, rgba(56,189,248,.30), transparent 70%),
    radial-gradient(32% 26% at 78% 22%, rgba(45,212,191,.22), transparent 70%),
    radial-gradient(40% 34% at 62% 82%, rgba(56,189,248,.16), transparent 70%);
  filter: blur(48px);
  animation: aurora-drift 24s ease-in-out infinite alternate;
}
@keyframes aurora-drift {
  from { transform: translate3d(-2%, -1%, 0) rotate(-2deg); }
  to   { transform: translate3d(2%, 2%, 0) rotate(2deg); }
}
@media (prefers-reduced-motion: reduce) {
  .aurora::before { animation: none; }
}
```

只用在 hero 一個區塊；內頁、表格、面板不要鋪。深色底效果好，
淺色底透明度再砍半（0.12–0.18）。

## 9. Pattern：Text-generate effect（逐詞生成感）

跟 split-text 的差別：逐「詞」而非逐字，帶 blur 霧化，像 AI 正在
把句子寫出來。適合 AI 功能的標題/空狀態，不要用在一般內文。

```tsx
export function GenerateText({ text }: { text: string }) {
  const words = text.split(" ");
  return (
    <span aria-label={text}>
      {words.map((w, i) => (
        <span key={i} aria-hidden className="gen-word"
          style={{ animationDelay: `${i * 0.1}s` }}>{w} </span>
      ))}
    </span>
  );
}
```

```css
.gen-word { display: inline-block; opacity: 0; filter: blur(8px);
  animation: gen-in 0.4s ease-out forwards; }
@keyframes gen-in { to { opacity: 1; filter: none; } }
@media (prefers-reduced-motion: reduce) {
  .gen-word { animation: none; opacity: 1; filter: none; }
}
```

中文沒有空格，改用手動切詞陣列傳入，stagger 0.12–0.18s。
全句總時長控制在 1.5s 內，太長就縮短句子而不是加速。

## 10. Pattern：Moving border（按鈕邊框光點繞行）

Border beam 的按鈕版：一個亮點沿圓角邊框跑。只給主要 CTA，
且同一畫面最多一個；次要按鈕保持安靜。

```css
.moving-border { position: relative; border-radius: 999px; overflow: hidden; }
.moving-border::before {
  content: ""; position: absolute; inset: -120%;
  background: conic-gradient(from 0deg, transparent 0 78%, #38bdf8 88%, transparent 96%);
  animation: border-orbit 3s linear infinite;
}
.moving-border > span { position: relative; display: block; margin: 1.5px;
  border-radius: inherit; background: var(--btn-bg, #0b1220); padding: .65rem 1.4rem; }
@keyframes border-orbit { to { transform: rotate(360deg); } }
@media (prefers-reduced-motion: reduce) {
  .moving-border::before { animation: none; }
}
```

## 11. Pattern：3D card tilt（卡片傾斜跟隨）

```tsx
onMouseMove={(e) => {
  const r = e.currentTarget.getBoundingClientRect();
  const px = (e.clientX - r.left) / r.width - 0.5;
  const py = (e.clientY - r.top) / r.height - 0.5;
  e.currentTarget.style.transform =
    `perspective(900px) rotateY(${px * 14}deg) rotateX(${-py * 14}deg)`;
}}
onMouseLeave={(e) => { e.currentTarget.style.transform = ""; }}
```

係數讓最大傾角 ≤8deg（上例 ±7deg）；transition transform 0.3s
ease-out，離開時拉長到 0.5s 回正比較柔。卡內文字不要跟著
translateZ 浮太多（≤24px），會暈。觸控裝置不觸發，無需處理；
但要確保 hover 傾斜不遮住相鄰卡片的點擊區。

## 12. Pattern：Lamp glow（標題上方光源展開）

Hero 標題上方一條光帶展開、向下暈開。只用一次、用在主標題；
跟 aurora 二選一，不要疊。

```css
.lamp { position: relative; text-align: center; padding-top: 3rem; }
.lamp::before { /* 光帶 */
  content: ""; position: absolute; top: 0; left: 50%; height: 2px;
  width: min(560px, 80%); transform: translateX(-50%) scaleX(0);
  background: linear-gradient(90deg, transparent, #38bdf8, transparent);
  animation: lamp-open 1s cubic-bezier(0.22,1,0.36,1) .2s forwards;
}
.lamp::after { /* 向下暈光 */
  content: ""; position: absolute; top: 0; left: 50%; width: min(640px, 90%);
  height: 180px; transform: translateX(-50%); pointer-events: none;
  background: radial-gradient(50% 100% at 50% 0%, rgba(56,189,248,.28), transparent 70%);
  opacity: 0; animation: lamp-glow 1.2s ease-out .45s forwards;
}
@keyframes lamp-open { to { transform: translateX(-50%) scaleX(1); } }
@keyframes lamp-glow { to { opacity: 1; } }
@media (prefers-reduced-motion: reduce) {
  .lamp::before { animation: none; transform: translateX(-50%); }
  .lamp::after { animation: none; opacity: 1; }
}
```

## 13. Pattern：Dock magnification + Bento hover

Dock（macOS 式圖示放大）：JS 算游標與每個圖示中心距離，
scale = 1 + 0.6 * exp(-(d/48)^2)，transition 0.2s ease-out。
圖示底座固定寬高、只 scale 圖示本身，版面不跳。適合工具列/
快捷入口，不適合主導覽（放大會讓點擊目標漂移）。

Bento hover：bento 格子 hover 時 = spotlight（§4）+ 內容微移
（translateY(-2px)）+ 邊框色變品牌色 40%，三者擇二即可，
全開會吵。格子大小先用內容重要性分級，不要全部等大
（等大卡片牆是 AI 味，見 design-reference-extraction）。

## 14. Pattern：拖曳排序（dnd-kit）

清單拖曳排序（專案進度拖曳、清單重排、看板欄內排序）不要自己
手刻 pointer 事件：捲動容器、觸控、鍵盤無障礙、放下動畫全是坑。
dnd-kit（clauderic/dnd-kit，MIT）是目前 React 拖曳的事實標準，
本節給原創使用 pattern 與可貼上的 sortable list 範例。

### 離線 caveat（先講清楚）

dnd-kit 是 npm 套件，**不會跟著本 repo 的 ZIP 進內網**。
內網要用，先在外網把套件備好再帶進去，二選一：

1. 外網專案 `npm install` 後，把 `node_modules/@dnd-kit/*`
   連同其依賴（`@dnd-kit/accessibility` 等）整包放進 GitHub，
   內網下載 ZIP 鏡像覆蓋。
2. 外網 `npm pack @dnd-kit/core @dnd-kit/sortable
   @dnd-kit/utilities @dnd-kit/modifiers` 產出 tarball，
   放進 repo，內網 `npm install ./vendor/*.tgz` 離線安裝。

沒備套件時不要硬上：退回「上移/下移按鈕」或 HTML5 原生
drag-and-drop（桌機可用、觸控不支援），並在交付時明說。

### 套件與基本骨架

```bash
npm install @dnd-kit/core @dnd-kit/sortable @dnd-kit/utilities
npm install @dnd-kit/modifiers   # 需要軸向限制時才裝
```

四個角色分清楚：

- `DndContext`：最外層，管 sensors、碰撞偵測、`onDragEnd`。
- `SortableContext`：包住清單，給 `items`（id 陣列）與 strategy。
- `useSortable({id})`：每列的 hook，給 listeners/attributes/
  transform/transition/isDragging。
- `DragOverlay`：拖曳中的浮動副本，讓原列留空位、視覺最順。

Sensors 預設要調：`PointerSensor` 加
`activationConstraint: {distance: 6}`，不然列上的按鈕/連結
點擊會被拖曳吃掉；`KeyboardSensor` 配
`sortableKeyboardCoordinates` 給鍵盤使用者（空白鍵拿起、
方向鍵移動、空白鍵放下）。

Strategy 選型：直式清單 `verticalListSortingStrategy`、
橫式 `horizontalListSortingStrategy`、格狀
`rectSortingStrategy`。只准直式移動再加 modifier
`restrictToVerticalAxis`（`@dnd-kit/modifiers`），
限制在父容器內用 `restrictToParentElement`。

### 可貼上範例：直式 sortable list（原創）

```tsx
import {useState} from 'react';
import {
  DndContext, DragOverlay, PointerSensor, KeyboardSensor,
  useSensor, useSensors, closestCenter,
  type DragEndEvent, type DragStartEvent,
} from '@dnd-kit/core';
import {
  SortableContext, useSortable, arrayMove,
  verticalListSortingStrategy, sortableKeyboardCoordinates,
} from '@dnd-kit/sortable';
import {CSS} from '@dnd-kit/utilities';
import {restrictToVerticalAxis} from '@dnd-kit/modifiers';

type Item = {id: string; label: string};

function Row({item}: {item: Item}) {
  const {attributes, listeners, setNodeRef, transform, transition, isDragging}
    = useSortable({id: item.id});
  return (
    <li ref={setNodeRef} {...attributes} {...listeners}
      style={{
        transform: CSS.Transform.toString(transform),
        transition,
        opacity: isDragging ? 0.4 : 1,   // 原位留半透明空位
        touchAction: 'none',              // 觸控拖曳不被捲動搶走
        cursor: 'grab',
      }}>
      {item.label}
    </li>
  );
}

export function SortableList({initial}: {initial: Item[]}) {
  const [items, setItems] = useState(initial);
  const [activeId, setActiveId] = useState<string | null>(null);
  const sensors = useSensors(
    useSensor(PointerSensor, {activationConstraint: {distance: 6}}),
    useSensor(KeyboardSensor, {coordinateGetter: sortableKeyboardCoordinates}),
  );
  const active = items.find(i => i.id === activeId);

  function onDragEnd(e: DragEndEvent) {
    setActiveId(null);
    const {active, over} = e;
    if (!over || active.id === over.id) return;
    setItems(prev => arrayMove(
      prev,
      prev.findIndex(i => i.id === active.id),
      prev.findIndex(i => i.id === over.id),
    ));
    // TODO: 在這裡把新順序存回後端/localStorage
  }

  return (
    <DndContext sensors={sensors} collisionDetection={closestCenter}
      modifiers={[restrictToVerticalAxis]}
      onDragStart={(e: DragStartEvent) => setActiveId(String(e.active.id))}
      onDragEnd={onDragEnd} onDragCancel={() => setActiveId(null)}>
      <SortableContext items={items.map(i => i.id)}
        strategy={verticalListSortingStrategy}>
        <ul>{items.map(i => <Row key={i.id} item={i} />)}</ul>
      </SortableContext>
      <DragOverlay>
        {active ? <div className="drag-ghost">{active.label}</div> : null}
      </DragOverlay>
    </DndContext>
  );
}
```

### 手感與常見坑

- **id 必須穩定**：用資料本身的 id，不要用陣列 index，
  重排後 index 會讓動畫與狀態全錯位。
- **整列可拖 vs 拖曳把手**：列上有按鈕/輸入框時，
  把 `listeners` 只綁在把手元素上，其餘區域保持可點。
- **捲動容器**：清單在可捲動區塊內時 dnd-kit 會自動捲動；
  列元素記得 `touchAction: 'none'`，不然手機一拖就捲頁。
- **SSR/hydration**：Next.js 等 SSR 環境把拖曳清單放
  client component（`'use client'`），避免 id 不一致的
  hydration 警告（dnd-kit 內部 id 需 `useId` 穩定化時傳
  `id` 給 `DndContext`）。
- **放下動畫**：`transition` 用 hook 給的預設即可；
  自訂時長保持 200–250ms，太久會覺得黏。
- **多欄看板**：每欄一個 `SortableContext`、共用一個
  `DndContext`，`onDragOver` 處理跨欄搬移、`onDragEnd`
  處理欄內排序；碰撞偵測改 `closestCorners`。
- **reduced-motion**：拖曳位移是功能不是裝飾，不必關；
  但放下/讓位動畫在 `prefers-reduced-motion` 時應縮短或取消。
- 驗收：滑鼠拖、觸控拖、鍵盤拿起/移動/放下、
  拖到清單外取消、重排後重新整理順序還在（有存檔的話）。


## 15. 無障礙與效能底線

- 每個動效都要有 `prefers-reduced-motion` 退路（直接顯示終態）。
- 只動 `transform` / `opacity` / `filter`，不要動 width/height/top。
- blur 動畫在低階裝置貴：blur 半徑 ≤12px、面積限標題。
- 進場動畫只播一次（IntersectionObserver 觸發後 unobserve），
  不要捲回去又重播。

## 16. 驗收 checklist

- [ ] 一個畫面主角動效 ≤2 種，其餘安靜。
- [ ] 所有動效有 reduced-motion 退路。
- [ ] 沒有新增 npm 依賴（或已確認外網可安裝且值得）。
- [ ] 光暈/流光用品牌色，沒有紫粉漸層。
- [ ] 375px 寬下標題 reveal 不溢出、不換行跳動。
- [ ] Hover 動效在觸控裝置不造成版面位移。
- [ ] Aurora/lamp 只出現在 hero 一處，文字對比仍達標。
- [ ] Moving border 同畫面 ≤1 個；tilt 最大傾角 ≤8deg。
- [ ] Dock 放大不推移版面、不當主導覽用。

## 17. Provenance 與授權（external only）

以下函式庫啟發了本 skill 的 pattern 選型，連結僅供出處與外網瀏覽，
內網不可達，也不要把其元件碼複製進 repo：

- DavidHDev/react-bits — MIT + Commons Clause，禁止販售/再散布
  其工具與匯出物；元件碼不 vendor。
- magicuidesign/magicui — MIT；可合法 vendor，但元件依賴
  framer-motion + Tailwind + shadcn 工具鏈，npm 套件不隨 repo
  進內網，故本 skill 改寫為零依賴原創 pattern。
- ibelick/motion-primitives — MIT；同上，依賴 Motion 套件，
  改寫為原創 pattern。
- Aceternity UI (ui.aceternity.com) — 專有授權（Aceternity License）：
  可用於個人/商業終端產品，但禁止再散布其源碼或做成競品元件庫；
  無公開 MIT repo。元件碼不 vendor，pattern 為原創改寫。
- nolly-studio/cult-ui — 免費版 MIT，可合法 vendor；但依賴
  Tailwind + Motion + shadcn 工具鏈，npm 不隨 repo 進內網，
  故改寫為零依賴原創 pattern。Cult UI Pro 為受限商業授權，
  Pro 元件/blocks 不碰。
- imskyleen/animate-ui — MIT + Commons Clause：可用於任何產品，
  但禁止販售/再散布元件本身；元件碼不 vendor，原創改寫。
- libraries.dev / landingfolio.com / navbar.gallery / cta.gallery —
  元件庫導航與版式靈感站，僅作出處與外網瀏覽參考（provenance
  only），截圖/素材不複製進 repo；找靈感後用
  design-reference-extraction 的臨摹訓練法抽參數。
- clauderic/dnd-kit — MIT（2026-12-25 查核 LICENSE，
  Copyright Claudéric Demers）；可合法 vendor，但交付形態是
  npm 套件，內網需先備 tarball/node_modules（見 §14 caveat），
  本 skill 只收原創使用 pattern，不 vendor 原始碼樹。
- GSAP / Motion / anime.js / Lottie — 已由 MotionReference 與
  free-ui-resources 覆蓋，不重複收錄。

載入驗證問題（內網 Copilot 能答出代表 skill 已載入）：
「motion-ui-components 裡 split-text reveal 的 stagger 間隔與
easing 是什麼？」正確答案：stagger 0.02–0.04s（中文 0.03–0.05s），
easing cubic-bezier(0.22,1,0.36,1)，duration 0.5–0.7s。
新增 pattern 驗證：「motion-ui-components 裡 3D card tilt 的
最大傾角與 aurora 背景透明度上限是多少？」正確答案：tilt ≤8deg
（係數 ±7deg），aurora 透明度 ≤0.35、淺色底 0.12–0.18，
且只用品牌色系不用紫粉。
