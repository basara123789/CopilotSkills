---
name: ai-video-director
description: Direct AI-generated short videos end to end — topic, script, storyboard, visual assets, prompts, generation, editing, voice/subtitles — with character-consistency identity locking (established character design over real-person frames, still-image confirmation before video, small motion first, reference + keyframe reuse across shots), a hard rule that board games in frame must be real box art composited in post, tool selection (built-in video, Higgsfield + Muse Video, Kling, Remotion, Editkin, Whisper) with cost/approval gates, and failure lessons from real production. Use when planning or producing AI avatar / virtual-host short videos. Fully offline methodology; external links are provenance only.
---

# AI Video Director（離線導演手冊）

AI 影片的品質不在生成模型，在導演：分鏡先行、身分鎖定、
真素材後製、成本閘門。本 skill 把一路實作累積的經驗與工具
整理成一支可離線照做的流程，給虛擬分身主持的短片用
（桌遊癌影片為主要場景，也適用一般 AI 主持人短片）。

本 skill 為 restricted intranet 設計：只有 GitHub 連得到外網。
生成工具本體（Higgsfield、Kling、即夢等）不會跟著 repo 進
內網；這裡給的是導演方法、分鏡模板、prompt 寫法與決策規則，
在外網執行生成時照此操作即可。登入、花錢、買 credits、
訂閱，一律先經使用者同意（見 §5 成本閘門）。

來源（provenance only，內容為本 repo 原創整理）：
- Levi 卧云 (@Leviwoyun) on X, 2026-12-18 — 三個導演 skill
  分享：Story Studio（konlu/story-studio，CC BY-NC-SA 4.0，
  非商業+相同方式分享，不複製）、Open Film Skills
  （62656456/ai-film-skills，Apache-2.0；方法論原創改寫）、
  ViMax（HKUDS/ViMax，MIT；Python 框架需外部 API，
  只取其角色參考重用/關鍵幀連貫方法，不 vendor 程式碼）。
- 宸希虛擬分身實作經驗（2026-12-20）：身分鎖定、真盒圖規則、
  Gemini/Hedra 失真教訓。
- 四月形象校正經驗（2026-12-16）：窄臉標準、靜態圖先確認。
- Higgsfield / Muse Video 2 查核（2026-12-20）。

## 0. 核心原則

1. **分鏡先行**：先有 shot list 才生成。沒有分鏡的生成是抽獎，
   每抽一次都在燒 credits。
2. **身分鎖定**：角色長相由「既有角色設計圖」定義，
   不是由真人影片幀重新發明（見 §3）。
3. **真素材後製**：畫面裡的實體產品（桌遊盒）必須是真圖，
   AI 只負責人和場景（見 §4 硬規則）。
4. **小步驗證**：靜態圖 → 6 秒小動作 → 才加運鏡/大動作。
   每一步過關才往下，臉漂移在最便宜的步驟抓到。
5. **成本閘門**：免費額度先行；任何登入/花費/訂閱先問使用者。
6. **場景合用途**：場景要服務內容，不要無條件套預設設定
   （交易影片就盯盤，不要塞女僕咖啡廳）。

## 1. 導演流程（八階段）

| 階段 | 產出 | 要點 |
|---|---|---|
| 1 選題 | 一句話主題 + 受眾 | 一支影片一個主題；先想標題再想內容 |
| 2 文案 | 口播稿（標秒數） | 中文口播約 4–5 字/秒；30 秒片 ≈ 130 字 |
| 3 分鏡 | shot list（§2 模板） | 每鏡 3–6 秒；先定鏡頭再定 prompt |
| 4 視覺資產 | 角色定版圖、真盒圖、背景圖 | 盒圖先取得才開工（§4） |
| 5 提示詞 | 每鏡一條 prompt | 身分鎖定段開頭原封貼上（§3） |
| 6 生成 | 每鏡 2–3 個候選 | 小動作先行；不合格只重抽該鏡 |
| 7 剪輯 | 粗剪→精剪 | 節奏對齊口播；數字呈現用 §7 |
| 8 配音/字幕 | AI 配音測試版 / 本人錄正式版 | Whisper 出字幕軸（§6） |

角色分工（一個人做也分開想，不要混）：
- **導演**：主題、節奏、取捨；最後說 yes/no 的人。
- **編劇**：文案與台詞，控制秒數。
- **分鏡/攝影**：鏡位、景別、運鏡；決定每鏡看什麼。
- **Prompt 工程**：把分鏡翻成模型聽得懂的話；身分鎖定段維護。
- **後製**：真盒圖合成、字幕、音效、封面。

## 2. Shot list 模板

每支影片開拍前填完這張表；填不完就不要生成。

```markdown
# 影片：<標題>（總長 <秒>，直式 9:16 / 橫式 16:9）
主題一句話：＿＿ 受眾：＿＿ 角色定版圖：<檔名>
真盒圖資產：<遊戲名 → 盒圖檔名>（缺圖先問使用者）

| 鏡 | 秒 | 景別/運鏡 | 畫面內容 | 台詞 | 動作幅度 | 備註 |
|---|---|---|---|---|---|---|
| 1 | 0–4 | 中景固定 | 角色在桌遊書櫃前打招呼 | 「今天介紹…」 | 小：點頭微笑 | 盒子空白，後製貼圖 |
| 2 | 4–10 | 近景推鏡 | 拿起盒子展示 | 「這款是…」 | 小：舉盒 | 盒面真圖合成 |
| 3 | 10–20 | 俯拍桌面 | 遊戲進行示意 | 玩法說明 | 中：手部動作 | 數字呈現 §7 |
| 4 | 20–28 | 中景固定 | 結語 + 診斷 | 「診斷：第X期！」 | 小 | 片尾固定格式 |
```

規則：
- 動作幅度分小/中/大；大動作鏡頭預算要留重抽次數，
  臉漂移機率隨幅度上升。
- 每鏡台詞先寫秒數，生成後對不上就剪，不要硬湊。
- 固定開場/結尾格式（招牌服裝、招牌台詞）建立辨識度。

## 3. 角色一致性（身分鎖定）

### 3.1 用角色設計圖鎖定，不要從真人幀重新發明

實作教訓：拿真人影片幀生成動畫分身，結果「不像」——
模型會平均、美化、改臉型。正確做法是以**既有角色設計圖**
（角色設定表、表情圖、招牌造型）為唯一身分依據，
真人照片只作輪廓參考。角色設計定版後，每支影片都用
同一組參考圖，不換來換去。

### 3.2 兩個角色的定版標準

**宸希（桌遊癌合作夥伴，已定版）**
- 方向：hololive 式動畫感、保留本人輪廓。
- 造型：粉色系、大圓眼、年輕可愛動畫臉；
  **髮型已定版：肩上短髮**（2026-12-21 使用者決定；
  側邊粗辮子版不採用）。
- 定版圖：`chenxi-avatar/` 肩上短髮版
  （media-generation-edit-this-illustration-change-0-f1933c88…）。
- 服裝可依 prompt 換，但固定 1–2 套招牌服裝建立辨識，
  換裝當特別企劃。

**四月（助理形象）**
- 齊瀏海、灰棕色髮、雙辮子/雙馬尾、小巧瓜子臉。
- **臉型標準：正臉窄、臉頰平順內收、不要大蘋果肌、
  不要圓胖臉**（生成預設偏圓，必須每次校正）。
- 主色天藍；地下偶像舞台服/女僕裝依場景選，場景合用途。

### 3.3 身分鎖定段（每條 prompt 開頭原封貼上）

```
Use the reference image as the exact identity of the character.
Keep the face identical to the reference: same face shape, same
jawline, same cheek width, same eyes, nose and lips, same
hairstyle and hair color. Do NOT make the face rounder or fuller.
Do NOT add apple cheeks. Anime style, clean line art, soft
cel shading. Small natural movements only; head stays mostly
still unless the shot says otherwise.
```

中文工具版：

```
以參考圖為唯一身分依據，臉與髮型必須與參考圖完全一致：
相同臉型、下顎線、臉頰寬度、五官、髮色髮型。
不要讓臉變圓變胖，不要大蘋果肌。動畫風格、乾淨線條、
柔和賽璐璐上色。只做小幅自然動作，頭部大致保持穩定。
```

### 3.4 驗證順序（不要跳步）

1. **靜態圖確認**：正臉半身一張，本人/使用者確認「這是她」
   才往下。臉太胖就在這步文字校正（「臉再瘦三分之一、
   去掉蘋果肌」），靜態校正最便宜。
2. **6 秒小動作**：點頭 + 一句台詞，驗臉漂移。
3. **加運鏡**：推鏡、橫移；臉還穩才加大動作。
4. **大動作/舞蹈最後**：所有模型通病，動作越大臉越變形；
   官方文件也警告大動作臉漂移。

### 3.5 跨鏡頭連貫（ViMax 方法）

- 每鏡生成時同時餵：角色定版圖 + 上一鏡關鍵幀。
  參考圖管身分，關鍵幀管場景/光線/服裝連貫。
- 流水線思維：Idea2Video（想法→分鏡→生成）、
  Script2Video（劇本→分鏡→生成）、Novel2Video（長文拆集）。
  桌遊癌短片用 Script2Video：文案先行，逐鏡生成。
- 同場景多鏡共用一張場景定版圖，避免書櫃每鏡長不一樣。

## 4. 硬規則：桌遊必須是真盒圖

**影片中出現的桌遊，不論背景還是實際介紹的遊戲，
圖都必須是真的（真實盒圖），不能憑空捏造。**
AI 直接畫的盒面文字幾乎必錯（亂碼、假遊戲名），一律不可用；
Hedra 生成圖的盒面文字就是前例。

做法：
1. 生成時角色拿**空白素色盒**，prompt 明寫：
   `blank plain box, no text, no artwork, solid color`；
   背景書架只做模糊色塊：`blurred colorful book spines,
   no readable text`。
2. 後製把真實盒圖（官方/BGG 盒面）透視貼合到空白盒上；
   背景要露臉的遊戲同樣用真圖合成。
3. 介紹哪款遊戲，先取得該款真實盒圖才開工；
   **找不到官方盒圖先問使用者**，不要讓 AI 自己畫。
4. 盒子角度越正、遮擋越少，後製貼合越自然；
   分鏡階段就設計好盒子朝向。

## 5. 工具版圖與決策規則

先分清三層：**引擎**（生成模型）≠ **平台**（商店/介面）
≠ **導演**（寫腳本分鏡的人/agent）。品質主要來自引擎+
導演，不來自平台訂閱。

| 工具 | 定位 | 何時用 | 注意 |
|---|---|---|---|
| 內建影片生成（Muse） | 引擎+平台 | 快速測試、靜態圖確認 | 先出靜態圖驗臉再圖生影片 |
| Higgsfield + Muse Video 2 | 平台+引擎 | 角色一致性系列短片、Soul ID 鎖身分 | credits 計費；免費額度不保證支數 |
| Kling | 引擎 | 動漫打戲/大動作對照組 | 與 Muse Video 實測比較再選 |
| 即夢 | 平台+引擎 | 中文 prompt、便宜 | 身分鎖定靠參考圖+鎖定段 |
| Gemini | 輔助生圖 | 靜態圖輔助 | 易把臉生成變胖；免費額度少（曾實測一天 3 次） |
| Hedra / HeyGen 類 | 說話頭像 | 純口播、臉要最穩 | 貴；盒面文字仍會亂碼（§4） |
| Remotion | 程式化影片 | 數據/數字動畫、批量版式 | 見 programmatic-video-numbers |
| Editkin | 桌面剪輯（使用者電腦） | 本機 AI 剪輯、MCP 接 Codex | 雲端 VM 用不了；不需為它訂 Claude |
| Whisper | 字幕 | 口播轉字幕軸 | 見 §6 |

決策規則：
- **不用為了平台訂導演工具**：導演位置（腳本/分鏡/prompt）
  助理就能坐；訂閱只買引擎額度，不買品味。
- **免費先行**：新平台先用免費 credits 跑 6 秒小動作驗臉，
  過關才談訂閱；按 Generate 前先看 credit 數字，
  超出免費額度就停。上市優惠/免費支數會變，**花費前重新查證**，
  不要把舊優惠當保證。
- **成本閘門**：登入帳號、買 credits、訂閱、綁卡——
  全部先經使用者明確同意，講清金額與用途才執行。
- 引擎對照（Muse Video vs Kling 這類）用同一分鏡、
  同一參考圖各跑一鏡再選，不要看宣傳片決定。

## 6. 聲音與字幕

- **測試期 AI 配音**：聽節奏與感覺，台詞秒數先對齊。
- **正式版本人錄**：虛擬分身的聲音是本人招牌；
  錄音對著分鏡秒數錄，剪輯對軸。
- 口播稿標秒數（4–5 字/秒），錄音/配音都照秒數走，
  畫面跟聲音，不要聲音追畫面。
- 字幕：Whisper 轉錄出時間軸（模型權重不隨 repo 進內網，
  外網執行），人工校對遊戲名/專有名詞——桌遊名最容易錯。
- 音效：轉場、數字登場、結尾招牌音效固定化，建立辨識。

### 6.1 字幕動態與文字退場詞彙表

原則：**知道效果的名字，才能一句話 brief 清楚。**
跟剪輯師或生成 AI 說「字幕活潑一點」沒用；
說「逐字彈入＋底色刷過，退場粒子散開」一次到位。
不要所有字幕都淡入淡出——那是沒想過的預設，不是風格。

#### 入場與強調（字幕／標題，約 12 種）

| 名稱 | 效果 | 適用 |
|---|---|---|
| 逐字彈入 pop-in | 字一個個彈出來 | hook、口號、歌詞重拍 |
| 打字機 typewriter | 逐字打出＋游標 | 懸念、訊息、旁白揭露 |
| 滑入 slide | 從邊緣滑進定位 | 一般字幕、資訊條 |
| 放大衝擊 scale punch | 由大縮到定位、帶震動 | 關鍵字、驚嘆、數字 |
| 描邊閃爍 highlight stroke | 關鍵字描邊亮起 | 重點詞標記 |
| 底色刷過 marker sweep | 螢光筆底色掃過 | 重點句、結論 |
| 逐行揭露 line reveal | 一行一行出現 | 條列、規則說明 |
| 彈跳落下 bounce drop | 從上方掉下彈兩下 | 歡樂、派對感標題 |
| 旋轉入場 rotate in | 小角度旋轉定位 | 活潑、轉場標題 |
| 模糊聚焦 blur-to-sharp | 糊到清楚 | 回憶、夢境、揭曉 |
| 故障抖動 glitch shake | RGB 分離抖動 | 科技、錯誤、反轉 |
| 手寫描繪 handwrite draw-on | 筆畫依序畫出 | 簽名、溫暖、手作感 |

#### 退場（約 20 種）

| 名稱 | 情緒／場景 |
|---|---|
| 粒子散開 particle dissolve | 夢幻、消失、歌詞 MV |
| 被風吹走 wind blow | 離別、季節、抒情 |
| 雜訊崩壞 noise decay | 科技、崩壞、恐怖 |
| 打字刪除 backspace | 更正、反悔、搞笑 |
| 帶狀擦除 band wipe | 俐落、資訊切換 |
| 文字落下 fall | 失敗、落空、笑點 |
| 水平線消失 line collapse | 收束、極簡轉場 |
| 3D 傾倒 tilt fall | 倒下、結束、喜劇 |
| 彈飛 pop out | 歡樂、被踢出局 |
| 中央閉合 center close | 舞台謝幕、章節結束 |
| 閃爍熄滅 flicker out | 燈滅、夜晚、懸疑 |
| 刪除線 strikethrough | 否定、改口、對照 |
| 縮放穿出 zoom through | 穿越、進入下一幕 |
| 閃光 flash | 衝擊、揭曉瞬間 |
| 煙霧上升 smoke rise | 神秘、消散 |
| 液化融化 melt | 炎熱、崩潰、怪誕 |
| 碎裂 shatter | 破碎、打擊、決裂 |
| 捲起 peel | 翻頁、揭開下一層 |
| 沉入下沉 sink | 低落、沉重、結尾 |
| 淡出 fade | 基準款；只在不需要情緒時用 |

#### 選型規則

- **退場跟情緒走**：歌詞 MV 用粒子／風吹／煙霧；
  桌遊解說用帶狀擦除／刪除線／彈飛；
  hook 標題用放大衝擊進、閃光或縮放穿出。
- **一支影片一個效果家族**：入場一種、退場一種，
  全片統一才有辨識度；每句換效果等於沒有風格。
- **可讀性優先**：對比夠、安全區內、不被 UI 遮；
  動態再帥，讀不到就是失敗。
- **跟配音節拍對齊**：關鍵字在重音那一幀登場，
  退場在句尾呼吸點，不要字幕比聲音早消失。
- **入場退場不要都吵**：一邊大動作，另一邊就收斂；
  兩邊都炸，觀眾只記得吵。

Brief 範例（一行講完）：
「標題逐字彈入、關鍵字底色刷過，句尾粒子散開退場，
跟配音重音對齊，字幕置底安全區。」

> 出處（僅靈感來源，內容為原創整理）：
> X @keito_fukugyo 2026-12-23 字幕文字動態整理；
> X @noel_ai_lab 2026-12-24 文字退場效果整理。

### 6.2 封面／標題字／OG 圖：文字排版生成（程式化，不要讓 AI 畫字）

封面大字、影片標題卡、OG 分享圖的文字，永遠用程式排版渲染，
不要叫生圖模型畫字（必糊、必錯字）。三條路線依場景選：

| 路線 | 工具（出處） | 適合 | 注意 |
|---|---|---|---|
| HTML/CSS → SVG/PNG | vercel/satori（MPL-2.0） | 封面圖、OG 圖、批量標題卡：用熟悉的 flex 排版寫版面，輸出向量再轉 PNG | 只支援 CSS 子集（flex 為主、無 grid 全功能）；字體要自己餵字型檔，中文需準備思源黑體等可商用字型並子集化，否則檔案巨大 |
| 文字測量與斷行 | chenglou/pretext（MIT） | 標題自動縮放、逐行排版、避開角色臉部的文字繞排：先量再排，不靠 DOM reflow 猜 | 是測量/排版引擎不是渲染器，畫出來仍靠 Canvas/SVG/DOM |
| DOM 截圖 | bubkoo/html-to-image（MIT） | 已經有做好的網頁版面（例如美食地圖、面板）直接截成分享圖 | 跨域圖片會 taint canvas 截不到；字體要等載入完成；截圖解析度用 pixelRatio 拉高（2–3x）再縮 |

選用規則：
- 批量、版型固定（每支影片一張封面）→ Satori 路線，版型寫一次、換字換圖。
- 單張、版面已存在於網頁 → html-to-image 截圖，不要重刻版面。
- 文字要跟角色/場景互動排版（繞臉、貼邊、逐字進場前先算位置）→ pretext 先量。
- shadcn-ui/ui（MIT）只是元件來源，不是文字工具；封面版面需要按鈕/徽章樣式時借它的視覺語言即可，不要為一張封面拉整套工具鏈。

離線 caveat（比照 dnd-kit）：以上皆 npm 套件，不隨 repo ZIP 進內網。
內網要用，先在外網把套件 tarball 或 node_modules 打包、經 GitHub 帶入；
帶不進去時的離線替代：Canvas 2D 手繪（measureText 量寬、逐行 fillText，
封面這種靜態圖完全夠用）、SVG 手寫 text 元素後轉 PNG、或在外網預烤好
封面模板圖、內網只換字重烤。方法論本身（先量後排、字體子集、2–3x 輸出）
離線就能用，不依賴套件。

出處：@awe0_io X 貼文 2026-12-26（8 個文字設計開源庫清單）；
授權 2026-12-27 查核各 repo LICENSE：satori MPL-2.0、pretext MIT、
html-to-image MIT、shadcn-ui/ui MIT。本節為原創整理，未 vendor 任何原始碼；
MPL-2.0 的 satori 若要 vendor 須保留其授權與原始碼可用性，預設只作外網工具使用。

## 7. 數字呈現（摘要）

15 種手法（count-up、slot reel、slam-in、單位後補、
前後對照、增減徽章、儀表、環形圖、長條比較、人數圖示、
時鐘省時、日曆翻頁、進度到目標、排行榜揭曉、手繪圈）
的選型表與 frame-based 實作在
**programmatic-video-numbers** skill，不要重複造。
影片裡的運用：人數/時間/評分用 count-up 或 slam-in，
排名用排行榜揭曉，結論數字用手繪圈圈出。
原則：一畫面一主數字、登場 0.6–1.2 秒、停留 ≥1 秒。

## 8. 失敗教訓清單（實作踩過的）

| 症狀 | 原因 | 對策 |
|---|---|---|
| 臉變胖/大蘋果肌 | 生成預設圓臉；Gemini 尤其明顯 | 身分鎖定段明寫禁止；靜態圖先校正「瘦三分之一」 |
| 不像本人 | 從真人幀重新發明臉 | 改用既有角色設計圖鎖定（§3.1） |
| 大動作臉漂移 | 所有模型通病 | 小動作→運鏡→大動作分步驗（§3.4） |
| 盒面文字亂碼/假遊戲 | AI 畫字必錯 | 空白盒生成+真盒圖後製（§4） |
| 場景 AI 味重 | 泛用模板、紫粉漸層、罐頭文案 | 先定設計合約；臨摹訓練法（design-reference-extraction） |
| 場景不合用途 | 無條件套預設設定 | 場景服務內容（§0.6） |
| 免費額度誤判 | 把宣傳支數當保證 | Generate 前看 credit 數字；花費前查證（§5） |
| 額度燒在抽獎 | 無分鏡直接生成 | shot list 填完才生成（§2） |
| 服裝每鏡不同 | prompt 沒鎖服裝 | 招牌服裝寫進鎖定段；換裝當企劃 |

## 9. 製作檢查清單

開拍前：
- [ ] shot list 填完（每鏡秒數/景別/台詞/動作幅度）
- [ ] 角色定版圖確認（宸希肩上短髮版 / 四月窄臉版）
- [ ] 真實盒圖資產到手（缺圖已問使用者）
- [ ] 身分鎖定段貼進每條 prompt
- [ ] 工具與額度確認（免費額度夠不夠；花費已獲同意）

生成中：
- [ ] 靜態圖過關 → 6 秒小動作過關 → 才加運鏡/大動作
- [ ] 每鏡餵定版圖 + 上一鏡關鍵幀
- [ ] 盒子空白、背景無可讀文字
- [ ] 不合格只重抽該鏡，不整支重來

後製：
- [ ] 真盒圖透視貼合，邊緣光影自然
- [ ] 字幕校對遊戲名/專有名詞
- [ ] 數字呈現一畫面一主數字
- [ ] 本人錄音對軸（正式版）/ AI 配音標明（測試版）
- [ ] 封面用定版臉，不用漂移幀

## 10. 驗收標準

- 臉：每一幀都認得出是同一個角色，臉型不圓胖、無大蘋果肌。
- 盒：所有桌遊皆真實盒圖，無 AI 捏造盒面/亂碼字。
- 連貫：服裝、場景、光線跨鏡一致（企劃換裝除外）。
- 節奏：台詞與畫面對齊，數字停留可讀完。
- 成本：實際花費在事先同意範圍內，額度用量有紀錄。

## 11. 內網驗證問題

同步後問 Copilot：
「ai-video-director 裡桌遊盒圖的硬規則是什麼？宸希髮型定版是哪個？」
答案：影片中桌遊必須用真實盒圖，生成時用空白素色盒+
模糊背景，後製透視貼真盒圖，找不到官方盒圖先問使用者；
宸希髮型已定版肩上短髮（2026-12-21 決定）。

新增驗證：「ai-video-director 裡封面大字為什麼不能讓 AI 畫？批量封面用哪條路線？」
正確答案：生圖模型畫字必糊必錯字，一律程式排版渲染；批量固定版型用
Satori（HTML/CSS→SVG/PNG）路線，npm 套件不隨 ZIP 進內網，離線替代是
Canvas 手繪或外網預烤模板。

## 12. 外網參考：AI Pose Gallery 姿勢／服裝圖庫（external only）

- AI Pose Gallery（ai-pose-gallery.anhao.app，@shimis_88 介紹，
  2026-12-28 收錄）：宣稱 14,022 張人物姿勢與服飾參考圖，
  供生圖時挑姿勢、換服裝、定場景構圖，減少 prompt 猜姿勢。
- MCP 接法（外網）：把 MCP server 指向
  ai-pose-gallery.anhao.app/mcp，讓 agent 自行挑姿勢/服裝生成；
  一句話指令即可要求多組不同姿勢、場景、服裝。
- 內網不可連：MCP 與圖庫網站皆為外部服務，內網離線部署
  用不了；要在外網先挑好參考圖、帶檔案進來，不要把圖庫
  內容 vendor 進 repo。
- 授權未查證：GitHub anhao/ai-pose-gallery 於 2026-12-28
  查核為空 repo、無 LICENSE，使用前查網站條款，
  商用與再散布條件確認前只作個人參考。
- 用法提醒：姿勢參考只借構圖，臉與身分仍照 §3 身分鎖定
  （四月窄臉、宸希肩上短髮定版圖），不要讓圖庫人物臉
  蓋掉角色定版。


## 13. Document/voice/animation tooling increments (2026-12-30)

Provenance: おかぴ (@okapi_fukugyo) X roundup 2026-12-30 of GitHub
repos for Muse. Original wording; tools are external references,
not vendored, and most need network/package installation outside
the intranet.

- MarkItDown — convert PDF/Office/HTML documents to Markdown for
  feeding scripts, rulebooks, and briefs to an agent. Useful before
  storyboard/script work; check output tables and reading order.
- Whisper — speech-to-text for subtitle timing (already referenced
  in §6); prefer local models for unpublished audio.
- Piper — local text-to-speech for draft narration. Licence was
  not verified on 2026-12-30 and GPL terms were flagged in the
  roundup; confirm licence and voice-model terms before any
  commercial or redistributed use.
- Manim — programmatic math/diagram animation; good for explainer
  inserts (scoring, probability, rules diagrams), not character
  acting. Render outside the intranet unless packages are approved.
- hyperframes — AI video-editing tooling to evaluate for rough-cut
  automation; verify licence, export quality, and whether it
  preserves identity-locked assets before adopting.
- Remotion licensing warning: companies with 4+ people may need a
  paid Remotion licence. Confirm current terms before company or
  commercial rendering; personal/small-team use differs.

## 14. Reference-video frame analysis increment (2026-12-31)

Provenance: 阿阳 (@2363yzzy) X post 2026-12-30 introducing an
open-source video-production skill pack. Original wording;
nothing vendored. Author claims (662 bundled skills, zero
dependency, up to ~99% 2D-anime recreation fidelity) are
unverified marketing figures — do not repeat them as fact.
Licence not verified on 2026-12-31; external only until checked.

- Workflow worth borrowing: feed a reference video, extract
  frames, and analyse composition, camera movement, character
  action, and transitions shot by shot before writing prompts.
- Output shape: bilingual (Chinese/English) generation prompts
  plus a storyboard report per shot, so a human can review the
  breakdown before spending generation credits.
- Apply identity rules first: frame analysis borrows camera and
  staging only; faces and identity still follow §3 locks, and
  board-game box art in frame must be real art composited after
  generation, never AI-invented.
- Verify before adopting: actual licence, model/API costs,
  whether "zero dependency" holds on Windows, and output quality
  on a short clip before trusting any fidelity claim.
