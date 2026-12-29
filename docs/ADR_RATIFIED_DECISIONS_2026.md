# Ratified Architectural Decision Records (ADRs) — Session S0

**Date:** 7 December 2026  
**Founder & Principal Systems Architect:** Mohamed Fathy, BPharm — Licensed Pharmacist (Egypt & Germany) & Systems Architect  
**Canonical PRD:** [`docs/PRD_CANONICAL_SPEC_2026.md`](PRD_CANONICAL_SPEC_2026.md)  
**Status:** **RATIFIED (Effective Prior to Session S1 Bring-Up)**

---

## ADR-001: Single Source of Truth per Agent (`SQLite -> C99 Codegen` + Versioned JSON CLI / Daemon)

- **Decision:** Each domain agent repository (`taryaq-agent`, `qala-agent`, `nibras-agent`) owns its authoritative rules dataset in SQLite (every row carrying statutory citation + SHA-256). At build time, SQLite generates tables for a single Strict ISO C99 (`-std=c99 -Wall -Wextra -Werror -O2`) evaluator compiled into the Rust runtime and exposed over a **versioned `--json` CLI / local daemon contract**.
- **Orchestrator Role (`Dubai`):** The `Dubai` repository orchestrates the three agent CLIs/daemons and bridge UX without duplicating domain rule engines or maintaining brittle Python `ctypes` struct ABIs.
- **PRD Alignment:** Aligns with `PRD_CANONICAL_SPEC_2026.md` §2 (C99 Brain 2), §3.2 (SQLite class formulary), §6 (pure C99 -> WASM portability), and §7.1 (agent repos own domain logic).

---

## ADR-002: Frontend Client Architecture — Option A (Next.js Static Export PWA)

- **Decision:** Ratified **Option A — Next.js Static Export PWA** (`next export` static bundle served by the local bridge / edge host and installable as a PWA across iOS, Android, Web, and Desktop).
- **Rationale:** Preserves literal compliance with `PRD_CANONICAL_SPEC_2026.md` §6 without amending the frozen PRD technology stack, while keeping zero server-side Node.js runtime dependency in air-gapped edge deployments.
- **Migration Path:** Current `bridge/cockpit.html` remains the verified S0 hosted judge sandbox while the Next.js Static Export PWA is ported cleanly in Session S7.

---

## ADR-003: Standardized Local Foundation Model (`Qwen 2.5 7B Instruct Q4_K_M`)

- **Decision:** Standardize all bilingual Arabic/English reasoning and structured tool-calling on **`Qwen 2.5 7B Instruct (Q4_K_M)`** running locally via `llama.cpp` (Vulkan on Minisforum UM790 Pro) / Ollama.
- **Retractions Enforced in S0:** Removed unverified `Jais 3 7B`, `AF_UNIX`, and `Laya 322M` runtime claims and purged the synthetic MD5 simulator (`adapters/laya_triage_adapter.py`) and hardcoded GBNF failure-index generator in `bench/bench_runner.py`.
- **PRD Alignment:** Aligns directly with `PRD_CANONICAL_SPEC_2026.md` §2 (`Qwen-2.5-7B`).


---
---

# Ratified Decisions — Session S2 (Executive Alignment)

**Date:** 27 December 2026 (35 days to the 31 January 2027 submission deadline)
**Decided by:** Mohamed Fathy (Lead) after the S2 project audit and drift analysis.
**Status:** **RATIFIED.** These ADRs override any earlier document that conflicts with them.

## ADR-004: One Runtime Source of Truth — Thin Orchestrator over Three Agent Daemons

- **Decision:** Every agent's business and safety logic lives **only** in its own repository (`taryaq-agent`, `qala-agent`, `nibras-agent`). Each agent runs as a local HTTP daemon (`:8091`, `:8092`, `:8093`) that speaks Contract `v1.1` (see `02_ARCHITECTURE_AND_CONTRACT.md` §3 and §5).
- **`Dubai` becomes a thin orchestrator:** it handles routing, LLM calls, UI hosting and the audit view. It holds **no** domain rules.
- **Deletions required by Gate G4 (24 Jan 2027):** Python domain clones in `bridge/` (`clinical_scribe.py` rule logic, Qala/Nibras calculators inside `openrouter_client.py`, the hardcoded PubMed fixture in `airlock.py`), the old C CLIs in `src/*_agent.c`, and the duplicated adapters in `adapters/`. Before deletion, each one must have a replacement daemon endpoint that passes the conformance check.
- **Why:** This ends the "four copies" split-brain. Each teammate can ship on their own without breaking Master.

## ADR-005: Equal-Depth Three-Track Entry, Protected by Weekly Gates

- **Decision:** We enter all three categories at full depth: Societal = Taryaq, Business = Qala, Personal = Nibras.
- **Condition:** Each track must pass the weekly gates in `03_ROADMAP.md` (G1 3 Jan, G2 10 Jan, G3 18 Jan, G4 24 Jan). If a track misses two gates in a row, the Lead re-scopes that track to its P0 fixes plus one signature feature. This is a safety net, not a change of strategy.

## ADR-006: Model Selection Protocol and Mandatory Quote-Then-Compute

- **Baseline:** `Qwen 2.5 7B Instruct Q4_K_M` stays the default (`ADR-003`).
- **Hardware:** Turn on Radeon 780M Vulkan acceleration on the UM790 Pro and log the measured speed to `bench/raw/`.
- **One-day head-to-head:** Benchmark `Qwen3-8B Q4_K_M` against the baseline on the same harness. Score it on (a) Arabic + Gulf-dialect understanding, (b) tool-argument extraction accuracy with Quote-Then-Compute enabled, (c) dropped-item rate, and (d) p50 and p95 latency. The model with the higher composite score wins. Ties go to the baseline. Record the result as ADR-006a, with raw logs saved.
- **Mandatory for every model:** **Quote-Then-Compute** (Contract §5). No number or entity that an LLM extracts may reach a C99/Rust safety gate unless the daemon has verified it against a verbatim source quote. If verification fails, the verdict is `REVIEW_REQUIRED`. It is never a guess.

## ADR-007: One User Interface — Next.js Static Export PWA

- **Decision:** `frontend/` (Next.js, `output: 'export'`) is the only production UI for all three tracks. It must bundle its fonts locally, make zero external network calls, and embed the `.wasm` safety core.
- **Retirement:** Once the PWA reaches feature parity, `bridge/cockpit.html` and `hud/` move to `_archive/`. Gate: G4.

## ADR-008: Signature Differentiators per Track (Greenlit)

| Track | P0 fixes (Gate G1) | Signature features (Gate G3) |
| :--- | :--- | :--- |
| **Taryaq** | Gulf-Arabic `"عوار"`/`"نغز"` false 998 alarm; remove all fabricated vitals/labs/DDx defaults; merge `TODO-1.2`; settle on one DHA SN 03/2019 rule | Honest trace-linked scribe + abstention on missing data; 3+ drug cumulative risk (e.g. "Triple Whammy"); NABIDH-ready FHIR R4 Bundle + CDS Hooks card |
| **Qala** | `--token` self-registration bypass; AED 50,000 gate must test total transaction exposure, not the duty amount; HMAC hash-chained audit log | Two-brain CaMeL isolation (quarantined document reader vs. trusted planner) + capability tokens bound to action/IBAN/amount/expiry; UAE `PINT-AE` e-invoice pre-validator |
| **Nibras** | Encrypt PII in all 7 structured vault tables; replace the circular UAE Pass stub with real Ed25519 file signing; one FadeMem formula shared by Rust and C99 | Bi-temporal memory (`valid_from`/`valid_to`/`superseded_by`) + `Gomaa` hybrid retrieval; bilingual RDC filing pack |

## ADR-009: Registration Strategy and Umbrella Domain Architecture

- **Registration (verified against the official DCDE FAQ, final portal check assigned to Gemini Ops):** One participant registration is sufficient. The official FAQ states that during the submission stage (Nov–Jan), participants *"can submit more than one application"* across categories without registering twice. **This supersedes any earlier assumption requiring separate participant accounts.** Plan: submit **three distinct applications** (Societal → `Taryaq`, Business → `Qala`, Personal → `Nibras`) under the existing registered profile, each with its own buyer persona, live subdomain URL, pitch deck, and 2.5-minute cable-pull demo video.
- **Earlier Registration Domain (`42berlinaiclub.de`):** Verified in Hostinger DNS that `dubai.42berlinaiclub.de` already points to the team VPS (`187.124.2.26`). Because a `.de` Berlin student-club domain weakens UAE commercial/sovereign positioning for Championship judges (20% Business Viability), we will **keep `dubai.42berlinaiclub.de` (plus `taryaq.`, `qala.`, `nibras.42berlinaiclub.de`) live as permanent redirects/mirrors** so nothing from the earlier registration breaks, while launching a dedicated UAE/sovereign umbrella domain for the three final applications.
- **New Umbrella Domain Shortlist (Hostinger Free Voucher `id: 35271347` Ready):** Hostinger portfolio holds an unclaimed `free_domain` credit (`status: pending_setup`). Verified available non-premium umbrella candidates (checked 29 Dec 2026):
  1. **`dubaisovereign.com`** (**\$0** via Hostinger free voucher; `.ai`, `.tech`, `.cloud` also available) → `taryaq.dubaisovereign.com`, `qala.dubaisovereign.com`, `nibras.dubaisovereign.com`
  2. **`sovereignagents.ae`** (paid `.ae` for maximum UAE native credibility; `.tech` / `.cloud` available for **\$0** voucher) → `taryaq.sovereignagents.ae`, `qala.sovereignagents.ae`, `nibras.sovereignagents.ae`
  3. **`gomaa.ae`** or **`gomaa.ai`** (names the shared sovereign platform after the `Gomaa` cognitive engine; `gomaa.tech` / `gomaa.cloud` available for **\$0** voucher) → `taryaq.gomaa.ae`, `qala.gomaa.ae`, `nibras.gomaa.ae`
  - **Final domain selection:** Lead picks 1 of the 3 above (by 31 Dec 2026) and routes all 3 subdomains through UM790 Pro tunnel + `187.124.2.26` VPS failover (`TODO-3.3`).
