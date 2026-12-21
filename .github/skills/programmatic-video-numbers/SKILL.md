---
name: programmatic-video-numbers
description: Present numbers/data in programmatic video (Remotion-style React compositions) and animated panels using 15 original number-presentation techniques — count-up, slot reel, slam-in, unit-after, before/after, delta badge, meter, donut, bar compare, people icons, clock, calendar flip, progress-to-goal, ranking reveal, hand-drawn circle — with frame-based interpolation patterns that work offline. Also covers a Whisper subtitle pipeline note. Use when making data-driven short videos, animated stats, or P&L/ranking reveals. Fully offline; external links are provenance only.
---

# Programmatic Video: Number Presentation (offline)

數字是影片裡最容易做得無聊、也最容易做得有記憶點的元素。
差別不在數字本身，在「怎麼登場」。本 skill 整理 15 種數字呈現
手法，附原創的 frame-based 實作 pattern（Remotion 式 React
composition，也可搬到一般網頁動畫），全部離線可用。

本 skill 為 restricted intranet 設計：只有 GitHub 連得到外網。
Remotion 本體與 npm 套件不會跟著 repo 進內網；這裡給的是
composition 寫法與參數，專案若已裝 Remotion 直接套，
沒裝也能用同樣的 interpolation 邏輯做網頁版動畫。

來源（provenance only，手法清單為靈感，pattern 為本 repo 原創）：
- ふじ (@fuji_ai_) on X, 2026-12-20 —「Claude Code×動画編集で
  使える数字の見せ方15選」展示影片；不複製其影片/素材。
- Ed · website.show (@edgrows) on X, 2026-12-21 — 動畫 repo
  清單中的 remotion-dev/skills；該 repo 無授權檔，不複製其內容。

## 0. 核心原則

- 一個畫面一個主數字。兩個大數字同時搶 = 兩個都沒被記住。
- 數字登場 0.6–1.2 秒，停留至少 1 秒讓人讀完，再切下一個。
- 動畫的終點值必須精確（count-up 不能停在 98.7 假裝 100）。
- 單位、比較基準、時間範圍跟數字一起出現，不要讓觀眾猜。
- 所有動畫用 frame 驅動（`useCurrentFrame`），不要用 CSS
  animation 或 setTimeout——render 時才會逐格正確。

## 1. 基礎工具：interpolate 與 easing

```tsx
import { useCurrentFrame, useVideoConfig, interpolate, spring } from "remotion";

// 線性映射 + 夾住範圍（最常用）
const progress = interpolate(frame, [start, start + 24], [0, 1], {
  extrapolateLeft: "clamp",
  extrapolateRight: "clamp",
});

// 彈簧登場（slam-in、badge 彈出）
const pop = spring({ frame: frame - start, fps, config: { damping: 12, stiffness: 180 } });
```

網頁版等價寫法：requestAnimationFrame + 同樣的 easing 函數
（easeOutExpo: `1 - Math.pow(2, -10 * t)`）。

## 2. 十五種手法（選型表）

| # | 手法 | 適合 | 關鍵參數 |
|---|---|---|---|
| 1 | Count-up 計數上升 | 總量、累計成果 | 0.8–1.2s，easeOutExpo，千分位 |
| 2 | Slot reel 老虎機逐位停 | 抽獎、隨機感、價格揭曉 | 每位延遲 4–6 frames 由左至右停 |
| 3 | Slam-in 砰地登場 | 衝擊數字、結論 | scale 1.6→1 + 微震動 2 frames |
| 4 | Unit-after 單位後補 | 強調量級（萬、%） | 數字先到，單位延遲 8 frames 彈入 |
| 5 | Before/After 前後對照 | 改善、成長 | 左右並列，箭頭或 delta 在中間 |
| 6 | Delta badge 增減徽章 | 漲跌、勝率變化 | ▲▼ + %，綠漲紅跌（台股紅漲綠跌，依受眾） |
| 7 | Meter 指針儀表 | 比例、達成率、風險 | 指針 -90°→目標角，spring 微過衝 |
| 8 | Donut 環形圖填滿 | 佔比、完成度 | stroke-dashoffset 動畫，中心放數字 |
| 9 | Bar compare 長條比較 | 兩者差距 | 同一基準線，長條由 0 長到目標 |
| 10 | People icons 人形圖示 | 「10 人中有 7 人」 | 10 個圖示逐個亮起，stagger 3 frames |
| 11 | Clock 時鐘省時 | 省下時間、效率 | 指針快轉 + 數字同步 count-down |
| 12 | Calendar flip 翻日曆 | 累積天數、連續紀錄 | 每翻一頁 +1 天，節奏漸快 |
| 13 | Progress-to-goal 進度條 | 離目標還差多少 | 填滿到目前值，缺口段閃爍或標註差額 |
| 14 | Ranking reveal 排行榜揭曉 | Top N、名次 | 由下往上逐名出現，第一名最後 + slam |
| 15 | Hand-drawn circle 手繪圈 | 圈出重點數字 | SVG path 描邊動畫，線條微抖 |

選型口訣：總量用 1、隨機用 2、結論用 3、比較用 5/9、
比例用 7/8/10、目標用 13、名次用 14、強調用 15。

## 3. Pattern：Count-up（最常用，先學這個）

```tsx
export function CountUp({ to, start = 0, durationInFrames = 30, decimals = 0, suffix = "" }) {
  const frame = useCurrentFrame();
  const t = interpolate(frame, [start, start + durationInFrames], [0, 1], {
    extrapolateLeft: "clamp", extrapolateRight: "clamp",
  });
  const eased = 1 - Math.pow(2, -10 * t); // easeOutExpo
  const value = to * eased;
  return (
    <span style={{ fontVariantNumeric: "tabular-nums" }}>
      {value.toLocaleString("en-US", {
        minimumFractionDigits: decimals, maximumFractionDigits: decimals,
      })}{suffix}
    </span>
  );
}
```

要點：`tabular-nums` 防數字寬度跳動；decimals 全程固定，
不要 1 位小數跳 2 位；負數（虧損）從 0 往下數，顏色同步。

## 4. Pattern：Slot reel 逐位停

```tsx
// 每位數字是一個直向捲動的 0-9 欄位，依序停在目標位
function DigitReel({ digit, start, stopFrame }) {
  const frame = useCurrentFrame();
  const spins = 2; // 先轉兩圈再停
  const total = spins * 10 + digit;
  const t = interpolate(frame, [start, stopFrame], [0, 1], {
    extrapolateLeft: "clamp", extrapolateRight: "clamp",
  });
  const eased = 1 - Math.pow(1 - t, 3);
  const offset = total * eased; // 以「格」為單位
  return (
    <span style={{ display: "inline-block", height: "1em", overflow: "hidden" }}>
      <span style={{ display: "block", transform: `translateY(${-offset}em)` }}>
        {Array.from({ length: total + 1 }, (_, i) => (
          <span key={i} style={{ display: "block", height: "1em" }}>{i % 10}</span>
        ))}
      </span>
    </span>
  );
}
// 使用：各位 stopFrame 依序 +5 frames，左到右停
```

## 5. Pattern：Donut + 中心數字同步

```tsx
const R = 80, C = 2 * Math.PI * R;
const t = interpolate(frame, [start, start + 36], [0, 1], {
  extrapolateLeft: "clamp", extrapolateRight: "clamp",
});
<svg width={200} height={200} viewBox="0 0 200 200">
  <circle cx={100} cy={100} r={R} fill="none" stroke="#e5e7eb" strokeWidth={16} />
  <circle cx={100} cy={100} r={R} fill="none" stroke="#0ea5e9" strokeWidth={16}
    strokeLinecap="round" strokeDasharray={C}
    strokeDashoffset={C * (1 - ratio * t)}
    transform="rotate(-90 100 100)" />
</svg>
// 中心數字用 CountUp，durationInFrames 與環形同步（36）
```

## 6. Pattern：Ranking reveal 排行榜

- 第 N 名先出現，往上逐名，間隔 10–14 frames。
- 每列進場：x 由 40→0、opacity 0→1，0.4 秒。
- 第一名最後出現 + slam-in（scale 1.15→1）+ 背景色塊掃過。
- 名次數字與主數字分開動：先名次、後數值 count-up。

## 7. Pattern：Hand-drawn circle 手繪圈

```tsx
// 橢圓 path，用 stroke-dasharray 做描邊；path 本身帶微抖才像手繪
const len = 640; // path 總長，實測後填入
const t = interpolate(frame, [start, start + 18], [0, 1], {
  extrapolateLeft: "clamp", extrapolateRight: "clamp",
});
<path d="M20,60 C30,15 180,5 240,25 C300,45 295,95 230,112 C160,130 35,118 22,78 C16,58 40,38 90,30"
  fill="none" stroke="#f43f5e" strokeWidth={5} strokeLinecap="round"
  strokeDasharray={len} strokeDashoffset={len * (1 - t)} />
```

圈的起點放在左上、順時針畫、結尾微微交疊，最像真人圈重點。

## 8. 字幕管線備註：Whisper

openai/whisper（MIT）可離線把語音轉字幕，適合影片後製：
先錄旁白 → Whisper 轉出帶時間戳的字幕 → 依時間戳在
composition 裡逐句顯示。注意：模型權重檔不隨 repo 進內網，
需外網下載後另行帶入；中文辨識建議用 large-v3 等級模型
並人工校對專有名詞。沒有模型時，改用手寫字幕陣列
（`{startFrame, endFrame, text}`）同樣能做逐句字幕。

## 9. 驗收 checklist

- [ ] 一個畫面只有一個主數字，停留 ≥1 秒。
- [ ] Count-up 終點精確，tabular-nums，小數位固定。
- [ ] 單位/基準/時間範圍與數字同時出現。
- [ ] 漲跌顏色符合受眾慣例（台股紅漲綠跌、幣圈綠漲紅跌）。
- [ ] 所有動畫 frame-driven，render 逐格檢查無跳格。
- [ ] 手法與訊息匹配（不是每個數字都 slam-in）。

## 10. Provenance 與授權（external only）

- remotion-dev/skills — 無授權檔，不複製其 skill 內容；
  本 skill 的 Remotion 寫法為通用 API 的原創範例。
  Remotion 本體授權另有商業條款，商用前自行確認。
- openai/whisper — MIT；僅引用其用途，未 vendor 程式碼/權重。
- @fuji_ai_ 展示影片 — 手法清單為靈感來源，不複製影片、
  畫面或素材；15 種手法的實作皆為本 repo 原創。

載入驗證問題（內網 Copilot 能答出代表 skill 已載入）：
「programmatic-video-numbers 裡 count-up 的 easing 與
duration 建議是什麼？」正確答案：easeOutExpo，0.8–1.2 秒
（約 24–36 frames @30fps），且要用 tabular-nums 防跳動。
