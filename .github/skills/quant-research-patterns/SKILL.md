---
name: quant-research-patterns
description: Paper-trading and quantitative research discipline, offline-first methodology. Backtest hygiene (lookahead bias, overfitting, fees/slippage, out-of-sample), multi-role research desk workflow, and news/intel filtering and dedup. Research and paper trading only — never connects to live orders. Use when designing or reviewing a trading strategy, backtest, scanner scoring, or paper-trading log.
---

# Quant Research Patterns (paper / research only)

Original methodology distilled 2026-12-28 from a finance-skills roundup
(@lifumq on X, provenance only). No code vendored. License check
2026-12-28: Freqtrade GPL-3.0, Backtrader GPL-3.0 (copyleft — do not
vendor into this repo), TradingAgents Apache-2.0, Horizon MIT.
AKShare / vn.py (A-share & futures data/platforms) and FinRL
(heavy RL stack) were deliberately excluded as not fitting crypto
paper trading. External data APIs are NOT reachable from the
intranet: fetch data outside, bring files in; this skill is the
offline discipline layer only.

Hard boundary: research and paper trading only. No API keys, no
wallet, no exchange login, no live orders. Any move to live trading
needs the user's separate explicit authorization and a verified
paper record first.

## 1. Backtest hygiene (Freqtrade / Backtrader style)

- Lookahead bias: a signal at bar t may only use data available at
  t. Indicators computed on the full series, future highs/lows, or
  same-bar close fills silently inflate results. Fill at next bar
  open (or a stated conservative price), never at the signal price.
- Fees and slippage are part of the strategy: charge taker fees on
  both sides, funding for perps, and a slippage allowance that grows
  as liquidity shrinks. A strategy that only works at zero cost does
  not work.
- Overfitting: every tuned threshold spends sample. Prefer few,
  round parameters; report how many variants were tried. If the
  best parameter is a spike between bad neighbors, it is noise.
- Out-of-sample: split time into train / validation / untouched
  test, or walk-forward. Parameters chosen on the full history have
  no honest score left.
- Survivorship and coverage: delisted/illiquid symbols and API
  rate-limit gaps (missed scans, skipped exit checks) belong in the
  report, not silently dropped. A gap during a stop-loss check is a
  real cost of the system.
- Regime separation: when rules change, archive the old ledger and
  start a clean account; never blend regimes into one equity curve.
  One variable at a time, or the comparison means nothing.
- Sample size before conclusions: tens of trades minimum, weeks not
  days. Report win rate, payoff ratio, max drawdown, and whether
  profit depends on one outsized win (infinite-game check: never
  touch the ruin boundary).

## 2. Multi-role research desk (TradingAgents style)

Split judgment into roles that each produce a written artifact, then
let them disagree before any paper entry:

| Role | Output | Must not do |
|---|---|---|
| Fundamentals / narrative | why this asset, catalyst, invalidation | set position size |
| Technicals | trend, levels, entry/stop/target prices | cherry-pick timeframe after the fact |
| Sentiment / flow | funding, open interest, social heat, liquidity | treat heat as direction |
| Risk | size cap, daily loss stop, correlation with open positions | be overruled by conviction |
| Trader | final paper order + one-line reason recorded | open without the other four |

Rules: the risk role has veto; every paper entry logs score,
direction, and reason at open time (not reconstructed later);
shadow rules (record-only hypothetical exits) accumulate evidence
before promotion to hard rules, and promotion needs user approval.

## 3. Intel filtering and dedup (Horizon style)

- Collect wide, filter hard: dedupe same-story reposts, drop
  engagement-bait and recycled lists, keep source + timestamp on
  every item so staleness is visible.
- Score before reading: relevance to held/watchlist assets, source
  track record, novelty vs already-known. Read top-k only.
- A digest beats a feed: fixed reporting windows, silence when
  nothing changed, failures and coverage gaps stated plainly.
- Claims of profit without wallet/trade records are advertising,
  not evidence. Extract only testable rules from such posts.

## 4. Paper-trading review checklist

- [ ] Entries logged with reason, score, direction, fees, funding
- [ ] Exits classified: stop / target / time / liquidity / manual
- [ ] Stop overshoot measured (planned vs actual exit), not assumed
- [ ] Daily caps enforced by code, counted in local timezone
- [ ] Coverage gaps (rate limits, missed checks) listed per period
- [ ] Old vs new regime reported separately after any rule change
- [ ] No parameter change without user approval; shadow first

## 5. Intranet verification question

「quant-research-patterns 裡回測為什麼不能用訊號當根收盤價成交？
風控角色有什麼權力？」
答案：那是 lookahead bias，訊號在 t 根只能用 t 時已知資料，
成交要用下一根開盤或保守價；風控角色有否決權，
信念再強也不能推翻倉位與每日虧損上限。
