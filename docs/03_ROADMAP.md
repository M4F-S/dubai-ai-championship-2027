# 03 — Master Championship Roadmap (Re-baselined 27 Dec 2026)

**Target:** Win **Best Societal AI Agent (`Taryaq`)**, **Best Business AI Agent (`Qala`)** and **Best Personal AI Agent (`Nibras`)**, plus **Dubai AI Agent of the Year**.
**Final Submission Deadline:** **31 January 2027.** Each track needs a prototype, a pitch deck and a 2.5-minute demo video. **Our internal submit date is 29 January.**
**Governing decisions:** `ADR-004` … `ADR-009` in [`ADR_RATIFIED_DECISIONS_2026.md`](ADR_RATIFIED_DECISIONS_2026.md).
**Why re-baselined:** The original Phase 0–2 dates (8–31 Dec) slipped. Qala has had no code commits since 1 Nov and Nibras none since 8 Nov. The old calendar lives in git history (`git log -p docs/03_ROADMAP.md`).

---

## Sprint Calendar and Gates

| Sprint | Dates | Everyone delivers | Gate (Lead verifies with commands, not claims) |
| :--- | :--- | :--- | :--- |
| **A — Unblock & P0** | 28 Dec – 3 Jan | GitHub access working; ADR-008 P0 fixes merged with tests; Lead publishes the Contract `v1.1` + QTC kit and runs the Qwen head-to-head | **G1 (Sat 3 Jan):** every P0 has a failing-then-passing test on `main`; `cargo test` green in all 3 repos |
| **B — Daemons & QTC** | 4 – 10 Jan | `<agent> serve` on its port with `/v1/health`, `/v1/capabilities`, `/v1/execute`; QTC enforced; `qtc_conformance` passes | **G2 (Sat 10 Jan):** `scripts/contract_conformance.sh 8091/8092/8093` exits 0 on the UM790 Pro |
| **C — Signature features** | 11 – 18 Jan | ADR-008 signature features, each behind a daemon tool with tests and citations | **G3 (Sun 18 Jan): FEATURE FREEZE.** Each feature demoable through `curl` against its daemon |
| **D — Integration & evidence** | 19 – 24 Jan | `Dubai` thin bridge wired to all 3 daemons; Python duplicates deleted; Next.js PWA; domain + tunnel live; per-track eval sets run with raw logs | **G4 (Sat 24 Jan): CODE FREEZE.** All 3 subdomains live over HTTPS; eval numbers recorded in `NUMBER_TRACEABILITY_MATRIX.md` |
| **E — Certify & submit** | 25 – 29 Jan | Cable-pull air-gap run on the UM790 Pro; 3 decks; 3 videos; final adversarial review | **Submit all 3 applications by Thu 29 Jan.** 30–31 Jan is buffer only |

## Critical Path (what breaks everything if it slips)
1. **Lead's QTC + daemon kit (31 Dec).** Both colleagues build on it in Sprint B.
2. **Qwen head-to-head (29–30 Dec).** Fixes the model, prompts and latency budget for every demo.
3. **Daemons on ports (G2).** Without them the bridge, the PWA and the domain can't integrate.
4. **Domain decision (by 31 Dec)** so DNS and TLS are proven well before G4.

## Accelerator & Finals (Feb – May 2027)
Semi-finals (Feb/Mar 2027), then the Grand Final in Dubai (first week of May 2027), then the Phase-2 physical AI hardware pods and Dubai clinic/SME pilots. **Not in scope before 29 Jan.**
