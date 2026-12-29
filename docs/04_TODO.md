# 04 — Strict Master To-Do List

**Rule:** Execute strictly in order. Never mark `[x]` without running and recording the verification proof.

---

## Phase 0: Governance, Docs Reorganization, Daily `rclone` Backups & Mini-PC Isolation

- [x] **`TODO-0.1` · Merge Verified Session `S1` (`PR #23`) into `main`**
  - *Proof:* Merged `f944954` on `main`; CI `C99 Sovereign Adapter CI` green; 14 raw evidence files in `bench/raw/`.
- [x] **`TODO-0.2` · Reorganize Docs in `Dubai` (Master Repo)**
  - *Proof:* Legacy Oct/Nov plans archived to `docs/archive/2026-10_11_legacy/`; `docs/01_PRD.md`, `docs/02_ARCHITECTURE_AND_CONTRACT.md`, `docs/03_ROADMAP.md`, `docs/04_TODO.md` installed; `test_submission_traceability.py` & `test_pilot.py` passed (12/12 OK).
- [ ] **`TODO-0.3` · Reorganize Docs & Clean Stale Claims in `taryaq-agent`, `qala-agent`, `nibras-agent`**
  - Archive legacy `PLAN.md` / stale docs; remove remaining `Jais 3` / `AF_UNIX` references in `taryaq-agent`; install track-specific `docs/01..04` in all 3 sibling repos; verify `cargo test` & `make test` pass.
- [ ] **`TODO-0.4` · Activate Automated Daily `rclone` Backups (Mac + Mini-PC → Google Drive)**
  - Create `scripts/daily_rclone_backup.sh` with `--backup-dir` version history + atomic SQLite `.backup`; install & test macOS `launchd` daily job; install `rclone` + `systemd` daily timer (`02:00`) as `root` on UM790 Pro (`chmod 600` config); verify live Drive upload.
- [ ] **`TODO-0.5` · Harden Minisforum UM790 Pro for Colleagues & Enable Radeon 780M Vulkan**
  - Enable `OLLAMA_IGPU_ENABLE=1` & log Vulkan speedup to `bench/raw/`; share `whisper-cli`, `piper`, models, and `emcc` in `/usr/local/`; lock `/home/mo237` (`700`); create isolated non-sudo `qala_dev` (`18092`) and `nibras_dev` (`18093`) with `MemoryMax=4G` systemd slices; verify isolation.
- [ ] **`TODO-0.6` · Issue Colleague Handoff Packages & Tailscale Single-Machine Share**
  - Share `agentsvps` (`100.122.195.39`) via Tailscale to Colleague 1 & 2 emails; grant GitHub repo-scoped access (`qala-agent` / `nibras-agent` with `main` branch protection); verify both colleagues can SSH and run tests.

- [ ] **`TODO-0.7` · (S2, by 31 Dec) Contract `v1.1` + Quote-Then-Compute Kit**: `scripts/contract_conformance.sh <port>` plus a reference QTC verifier and test vectors that the colleagues reuse (`02_ARCHITECTURE_AND_CONTRACT.md` §5).
- [ ] **`TODO-0.8` · (S2, 29–30 Dec) Vulkan iGPU on + `Qwen 2.5 7B` vs `Qwen3-8B` Head-to-Head** (`ADR-006`): raw logs to `bench/raw/`, decision recorded as ADR-006a.
- [ ] **`TODO-0.9` · (S2) Archive Contradictory Docs and Fix the Air-Gap Leak**: move `CHAMPIONSHIP_SUBMISSION_DOSSIER_2026.md`, `architecture_summary_report.md`, `CANONICAL_MASTER_SPECIFICATION_2026.md`, `bench/RESULTS.md` and `benchmarks/GOLDEN_EVAL_REPORT.md` to `docs/archive/` (wrong 64 GB / Jais / Laya claims); remove the Google Fonts link from `bridge/cockpit.html`; set one DHA SN 03/2019 rule across all files.
- [ ] **`TODO-0.10` · (S2) Fix the Mac Daily Drive Backup**: launchd job fails with `Operation not permitted` (macOS privacy block on Desktop). The last good backup was 8 Dec. Grant Full Disk Access to `/bin/bash` (or move the script outside Desktop) and verify the heartbeat file on Drive.

---

## Phase 1: Track 1 — `Taryaq` Medical Agent Deep Build (`/Desktop/taryaq-agent`)

- [ ] **`TODO-1.1` · SQLite Formulary (140+ Drugs, 54 Classes) → Pure C99 & `.wasm` Codegen** (fix Colchicine+Clarithromycin at all eGFRs & Colchicine in dialysis/ESRD)
- [ ] **`TODO-1.2` · Posology Calculators (CKD-EPI 2021, Child-Pugh) + Law 30/2021 & DHA SN 03/2019 Unification**
- [ ] **`TODO-1.3` · Authoritative Medical Guidelines RAG (KDIGO/ADA/ACC/GINA/GOLD/DHA) + Airlock HITL → RAG Promotion**
- [ ] **`TODO-1.4` · Honest Ambient Scribe, Ranked DDx, Care Plan Targets & One-Click NABIDH FHIR R4 + eClaimLink Export**
- [ ] **`TODO-1.5` · 24/7 Patient Companion (998 Triage, Prayer-Time/Ramadan Scheduler, Latin Rx, Lab Literacy) + JSON Daemon (`:8091`)**
- [ ] **`TODO-1.6` · Held-Out 100-Case Pharmacist Clinical Safety Benchmark (Target: 0% False Negatives)**

---

## Phase 2: Colleague Tracks (`qala-agent` & `nibras-agent`, Reviewed by Lead + Hermes)

- [ ] **`TODO-2.1` · `qala-agent` Core:** SQLite → C99/`.wasm` codegen, Corporate Tax 9%, VAT 5%, **Jan 2027 `PINT-AE` UBL 2.1 XML pre-validator + Mirsal II CIF reconciler**, Tau-3 `>= 50k`, HMAC audit chain, Linux Landlock.
- [ ] **`TODO-2.2` · `qala-agent` Mesh & Daemon (`:8092`):** Real `Procure` & `Ops` tools, 6-Dept DAG execution, MCP annotations & `/.well-known/agent-card.json`.
- [ ] **`TODO-2.3` · `nibras-agent` Civic Core:** SQLite → C99/`.wasm` codegen, **Law 26/2007 Art. 14 90-day notice gate** + Decree 43/2013 Smart Rental Index input + **bilingual RDC dispute pack**, DEWA, RTA/Salik, KHDA, Golden Visa, UAE Pass.
- [ ] **`TODO-2.4` · `nibras-agent` Vault, FadeMem & Daemon (`:8093`):** Real AES-256-GCM Family Office Vault + SAFE/board tracker, Temporal FadeMem (`valid_from`/`superseded_by`), 3-factor CFI (`>0.70` focus mode).

---

## Phase 3: Cross-Platform Next.js Static Export PWA, `.wasm` & Live Domain (`Dubai`)

- [ ] **`TODO-3.1` · Unified Orchestrator Bridge (`Dubai/bridge` → `:8091` / `:8092` / `:8093` + Structured `Qwen 2.5 7B`)**
- [ ] **`TODO-3.2` · Next.js Static Export PWA (`output: 'export'`) + `dubai_safety_core.wasm` + Browser WAV STT + Real Piper TTS**
- [ ] **`TODO-3.3` · Custom Umbrella Domain (`taryaq.`, `qala.`, `nibras.<domain>`) → Live UM790 Pro Tunnel + VPS Failover**

---

## Phase 4: Air-Gap Hardware Certification, 3 Decks, 3 Videos & Final Submission

- [ ] **`TODO-4.1` · Full Air-Gapped UM790 Pro Run (Ethernet/Wi-Fi Unplugged) + Final Hermes Certification**
- [ ] **`TODO-4.2` · 3 Track Pitch Decks (Including Phase-2 Physical AI Gadget Roadmap) & Final `NUMBER_TRACEABILITY_MATRIX.md`**
- [ ] **`TODO-4.3` · Record 3 Live 2.5-Minute "Cable-Pull" Demo Videos & Submit All 3 Tracks Before 31 Jan 2027**
