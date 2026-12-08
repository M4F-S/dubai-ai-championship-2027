# 01 — Master Product Requirements Document (PRD Index)

**Competition:** Dubai Create AI Agents Championship 2026–2027 (Dubai Chamber of Digital Economy)  
**Founder & Principal Systems Architect:** Mohamed Fathy, BPharm — Licensed Pharmacist (Egypt & Germany) & Systems Architect  
**Final Submission Deadline:** 31 January 2027 (Prototype + Pitch Deck + 2.5-Min Demo Video)  
**Status:** **FROZEN BASELINE**

---

## 1. Authoritative PRD & Ratified Amendments
This document is the numbered entry point to our frozen product specification:
1. **Frozen Canonical PRD (`V2.0-FROZEN`):** [PRD_CANONICAL_SPEC_2026.md](PRD_CANONICAL_SPEC_2026.md)
2. **Ratified Architecture Decisions (ADRs):** [ADR_RATIFIED_DECISIONS_2026.md](ADR_RATIFIED_DECISIONS_2026.md)
   * **ADR-001:** Single source of truth per agent (`SQLite -> C99 Codegen` + versioned `--json` CLI/daemon contract; no brittle Python `ctypes` struct duplication).
   * **ADR-002:** Frontend client is **Option A — Next.js Static Export PWA (`output: 'export'`)** + client-side `.wasm` C99 safety core across iOS, Android, Web, and Desktop.
   * **ADR-003:** Standardized local foundation model is **`Qwen 2.5 7B Instruct (Q4_K_M)`** running locally on the Minisforum UM790 Pro (AMD Ryzen 9 7940HS + Radeon 780M, 32 GB DDR5 = 15.4 GiB Linux RAM + 16 GiB BIOS UMA VRAM).

---

## 2. Official Championship Categories & Team Ownership
| Category (USD 150K Grant Each) | Agent | Repository | Owner |
| :--- | :--- | :--- | :--- |
| **Best Societal AI Agent** | **Taryaq (ترياق)** — Sovereign Clinical OS | `M4F-S/taryaq-agent` | Mohamed Fathy (Lead) |
| **Best Business AI Agent** | **Qala (القلعة)** — Autonomous Enterprise OS | `M4F-S/qala-agent` | Colleague 1 (Gated by Lead) |
| **Best Personal AI Agent** | **Nibras (نبراس)** — Sovereign Life OS | `M4F-S/nibras-agent` | Colleague 2 (Gated by Lead) |
| **Master Control & Unified PWA** | **Tri-Track Orchestrator & Review Plane** | `M4F-S/dubai-ai-championship-2027` | Mohamed Fathy (Lead) |

---

## 3. Non-Negotiable Product Invariants (Rule 1 & Zero Mocks)
1. **No Mock Models / No Simulated Numbers:** Every reported latency, accuracy, throughput, or thermal figure must trace to a raw captured log in `bench/raw/` and `docs/NUMBER_TRACEABILITY_MATRIX.md`.
2. **Two-Brain Neuro-Symbolic Safety:** Brain 1 (`Qwen 2.5 7B` with structured JSON schema) proposes; Brain 2 (Strict ISO C99 `-std=c99 -Wall -Wextra -Werror -O2` + Rust runtime) deterministically verifies or blocks every safety-critical action before execution.
3. **100% Air-Gap Runtime Sovereignty:** Live user queries run offline against local verified RAG + C99/Rust. Internet updates occur *only* through the PII-scrubbed, domain-whitelisted **Curated Airlock** staged in **HITL Quarantine** before promotion to local RAG.
4. **Honest Statutory Positioning:** Use *"engineered to align with UAE PDPL (Decree-Law 45/2021) and DESC ISR v3.1"* and *"Strict ISO C99"* (never claim uncertified third-party compliance or MISRA).
