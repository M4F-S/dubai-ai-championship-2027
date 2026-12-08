# AGENT INSTRUCTIONS — DUBAI MASTER CONTROL PLANE (`/Desktop/Dubai`)

**Role:** Master Orchestrator, Integration Test Harness, Next.js Static PWA & Adversarial Review Gate  
**Founder & Lead Systems Architect:** Mohamed Fathy, BPharm — Licensed Pharmacist (Egypt & Germany) & Systems Architect

## Mandatory Reading Order (Zero Drift)
Before writing any code or documentation in this repository, read ONLY these four living documents in order:
1. [`docs/01_PRD.md`](docs/01_PRD.md) — Frozen Product Requirements & Ratified ADRs (`ADR-001`..`ADR-003`)
2. [`docs/02_ARCHITECTURE_AND_CONTRACT.md`](docs/02_ARCHITECTURE_AND_CONTRACT.md) — Frozen `v1.0` JSON/HTTP/C99/WASM Contract
3. [`docs/03_ROADMAP.md`](docs/03_ROADMAP.md) — Weekly Milestones to 31 January 2027
4. [`docs/04_TODO.md`](docs/04_TODO.md) — Active Strict To-Do List

**Never read or cite files inside `docs/archive/` for implementation.**

## Non-Negotiable Operating Rules
1. **1 Session = 1 Checklist ID (`TODO-X.Y`) = 1 Clean PR.** Never push directly to `main`.
2. **Workspace Isolation:** Do not edit internal domain logic of `taryaq-agent`, `qala-agent`, or `nibras-agent` from inside `Dubai`; those repositories own their domain SQLite datasets, Rust runtimes, and C99/WASM evaluators (`ADR-001`).
3. **Rule 1 Provenance:** Zero mock models, zero synthetic accuracy claims, zero unmeasured numbers. Every metric must trace to a raw log in `bench/raw/`.
4. **Verification Gate:** Every PR must pass `make clean && make test` cleanly (Strict ISO C99 `-std=c99 -Wall -Wextra -Werror -O2`).
