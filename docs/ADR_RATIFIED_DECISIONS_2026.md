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
