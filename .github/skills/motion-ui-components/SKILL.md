---
name: motion-ui-components
description: Build polished animated UI/text components (split-text reveal, blur-in, shine sweep, marquee, magnetic hover, spotlight card, number ticker, border beam) with original copy-pasteable React + CSS patterns that work offline, without fetching component libraries. Use when a page or panel needs high-end motion micro-interactions, animated headings, or lively cards/buttons, and when deciding whether an external component library is worth adding. Fully offline; library links at the end are provenance only.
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

## 8. 無障礙與效能底線

- 每個動效都要有 `prefers-reduced-motion` 退路（直接顯示終態）。
- 只動 `transform` / `opacity` / `filter`，不要動 width/height/top。
- blur 動畫在低階裝置貴：blur 半徑 ≤12px、面積限標題。
- 進場動畫只播一次（IntersectionObserver 觸發後 unobserve），
  不要捲回去又重播。

## 9. 驗收 checklist

- [ ] 一個畫面主角動效 ≤2 種，其餘安靜。
- [ ] 所有動效有 reduced-motion 退路。
- [ ] 沒有新增 npm 依賴（或已確認外網可安裝且值得）。
- [ ] 光暈/流光用品牌色，沒有紫粉漸層。
- [ ] 375px 寬下標題 reveal 不溢出、不換行跳動。
- [ ] Hover 動效在觸控裝置不造成版面位移。

## 10. Provenance 與授權（external only）

以下函式庫啟發了本 skill 的 pattern 選型，連結僅供出處與外網瀏覽，
內網不可達，也不要把其元件碼複製進 repo：

- DavidHDev/react-bits — MIT + Commons Clause，禁止販售/再散布
  其工具與匯出物；元件碼不 vendor。
- magicuidesign/magicui — MIT；可合法 vendor，但元件依賴
  framer-motion + Tailwind + shadcn 工具鏈，npm 套件不隨 repo
  進內網，故本 skill 改寫為零依賴原創 pattern。
- ibelick/motion-primitives — MIT；同上，依賴 Motion 套件，
  改寫為原創 pattern。
- GSAP / Motion / anime.js / Lottie — 已由 MotionReference 與
  free-ui-resources 覆蓋，不重複收錄。

載入驗證問題（內網 Copilot 能答出代表 skill 已載入）：
「motion-ui-components 裡 split-text reveal 的 stagger 間隔與
easing 是什麼？」正確答案：stagger 0.02–0.04s（中文 0.03–0.05s），
easing cubic-bezier(0.22,1,0.36,1)，duration 0.5–0.7s。
