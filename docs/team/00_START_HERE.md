# 00 — START HERE: Team Operating Guide (Sprint S2, 27 Dec 2026 → 29 Jan 2027)

**Read this first, whether you are a human teammate or an AI agent.** Then read your own brief.

| Who | Owns | Your brief |
| :--- | :--- | :--- |
| **Mohamed Fathy (Lead)** | `Dubai` (orchestrator, UI, domain, submission) + `taryaq-agent` (Societal) | [`BRIEF_MOHAMED_TARYAQ_AND_MASTER.md`](BRIEF_MOHAMED_TARYAQ_AND_MASTER.md) |
| **Colleague 1** | `qala-agent` (Business) | `qala-agent/docs/05_SPRINT_BRIEF.md` |
| **Colleague 2** | `nibras-agent` (Personal) | `nibras-agent/docs/05_SPRINT_BRIEF.md` |
| **Gemini chat agent (Ops)** | Registration, domain, reviews, decks/video scripts, standup digests (no code) | [`BRIEF_GEMINI_OPS_AGENT.md`](BRIEF_GEMINI_OPS_AGENT.md) |

## 1. The Five Decisions (ratified 27 Dec, full text in `../ADR_RATIFIED_DECISIONS_2026.md`)
1. **ADR-004:** Each agent's rules live only in its own repo, served as a daemon (`:8091` Taryaq, `:8092` Qala, `:8093` Nibras). `Dubai` is a thin router plus the UI.
2. **ADR-005:** All three tracks are entered at full depth, protected by weekly gates.
3. **ADR-006:** `Qwen 2.5 7B` is the baseline, GPU on, with a one-day head-to-head against `Qwen3-8B`. **Quote-Then-Compute is mandatory**: an AI-extracted number never reaches a safety gate without a verified verbatim quote.
4. **ADR-007:** One UI: the Next.js offline PWA.
5. **ADR-008:** P0 fixes and signature features per track (see your brief).

## 2. Calendar and Gates (`../03_ROADMAP.md`)
- **G1 Sat 3 Jan:** P0 fixes merged, each with tests.
- **G2 Sat 10 Jan:** daemon + QTC pass `scripts/contract_conformance.sh`.
- **G3 Sun 18 Jan:** feature freeze.
- **G4 Sat 24 Jan:** code freeze; domain live.
- **Thu 29 Jan:** submit all 3 applications.

## 3. Where Things Live
- **GitHub = source of truth for code and docs.** Repos: `M4F-S/dubai-ai-championship-2027`, `M4F-S/taryaq-agent`, `M4F-S/qala-agent`, `M4F-S/nibras-agent`.
- **Google Drive (`Dubai_AI_Championship_2027/`) = read-only mirror** for the Gemini agent and for non-coders. **Never edit code in Drive.** It is overwritten on each sync.
- **UM790 Pro (Minisforum)** is the demo and benchmark machine. Numbers come only from there and are saved in `bench/raw/`.

## 4. How We Work
1. **Branch → PR → review → merge.** Never push to `main` directly. Branch names: `feat/<todo-id>-<slug>` or `fix/<slug>`.
2. **Every PR must:** link its TODO ID, include a test that failed before the change, show `cargo test` (or `make test`) output in the description, and contain **no number without a source** (Global Rule 1).
3. **Daily async standup** (by 21:00 Dubai time) as a comment on the repo's pinned "Standup" issue: *Done / Next / Blocked*. The Gemini Ops agent summarizes these for the Lead.
4. **Twice-weekly 20-minute sync** (Mon and Thu): gate status only.
5. **AI coding agents** working in any repo must read `docs/01..04`, this file and the owner's brief before editing, and must keep to the contract in `Dubai/docs/02_ARCHITECTURE_AND_CONTRACT.md`.

## 5. Non-Negotiables (from `PROJECT_GLOBAL_RULES.md`)
- No mock theater: no hardcoded demo fallbacks, no fabricated defaults, no fixtures pretending to be live data.
- Fail-closed: when in doubt, return `REVIEW_REQUIRED`.
- Cite UAE/DHA statutes for every rule (`rule_id`, citation, source URL, SHA-256).
- Zero external network calls at demo runtime (cable-pull test).
