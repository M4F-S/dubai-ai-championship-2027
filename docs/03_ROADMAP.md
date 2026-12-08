# 03 — Master Championship Roadmap (Dec 2026 – May 2027)

**Target:** Win **Best Societal AI Agent (`Taryaq`)**, **Best Business AI Agent (`Qala`)**, and **Best Personal AI Agent (`Nibras`)** + **Dubai AI Agent of the Year**.  
**Final Submission Deadline:** **31 January 2027** (Prototype + Pitch Deck + 2.5-Min Demo Video per track).

---

## Weekly Milestone Calendar

| Phase / Dates | Focus | Exit Gate |
| :--- | :--- | :--- |
| **Phase 0 (8–10 Dec 2026)** | Merge PR #23 (`S1`), reorganize all 4 repos into `docs/01..04`, activate daily `rclone` backups (Mac + Mini-PC), enable Radeon 780M Vulkan (`OLLAMA_IGPU_ENABLE=1`), isolate `qala_dev` & `nibras_dev` on UM790 Pro, hand off Business & Personal repos | All 4 repos clean; daily Drive backups verified; colleagues SSH-tested safely |
| **Phase 1 (11–24 Dec 2026)** | **Taryaq Medical Deep Build (You):** SQLite → C99/WASM codegen (140+ drugs, 54 classes), fix dialysis/eGFR rules, CKD-EPI & Child-Pugh, KDIGO/ADA/ACC/DHA RAG + Airlock promotion, honest SOAP + Ranked DDx + NABIDH FHIR R4 + eClaimLink, Patient Companion & JSON daemon | Taryaq CLI/daemon passes 100% contract tests + 0% false negatives on clinical safety checks |
| **Phase 2 (11–31 Dec 2026, parallel)** | **Colleague Tracks (Monitored & Reviewed by You):** Colleague 1 completes `qala-agent` (6-dept DAG, Jan 2027 `PINT-AE` e-invoice pre-validator, Mirsal II exemptions, Nafis, HMAC ledger); Colleague 2 completes `nibras-agent` (6 civic engines + Art. 14 90-day notice gate + RDC pack, real AES-256-GCM Vault, Temporal FadeMem & 3-factor CFI) | Both repos pass Linux CI, Hermes adversarial review, and Contract `v1.0` |
| **Phase 3 (1–14 Jan 2027)** | **Unified Bridge, Next.js Static Export PWA & Custom Domain:** Wire `Dubai/bridge` to all 3 agent daemons + structured `Qwen 2.5 7B`; build Next.js `output: 'export'` PWA (`iOS/Android/Web/Desktop`) + `dubai_safety_core.wasm` + real browser WAV STT + Piper TTS; launch dedicated track URLs (`taryaq.`, `qala.`, `nibras.<domain>`) tunneled to UM790 Pro with VPS failover | All 3 portals live over HTTPS, responsive on mobile, running real local LLM + C99/Rust |
| **Phase 4 (15–28 Jan 2027)** | **Air-Gap Hardware Certification & Submission Package:** Physical Ethernet/Wi-Fi cable-pull full run on UM790 Pro, 100-case held-out pharmacist eval, final Hermes audit, 3 separate pitch decks (including Phase-2 Physical AI Gadget roadmap), and 3 live 2.5-min demo videos | Reproducible `bench/raw/` evidence + 3 complete submission packages |
| **Submission (29–31 Jan 2027)** | Buffer, dry-run checks, and final portal submission for all 3 categories | Submitted ahead of deadline |
| **Accelerator & Finals (Feb–May 2027)** | Semi-Finals (Mar 2027) → Grand Final in Dubai (First week of May 2027) → Phase-2 **Physical AI Hardware Pod** (Taryaq Clinical Desk Pod / Qala Hardware Signing Key / Nibras Executive Cube) + Dubai clinic/SME pilots | Stage-ready physical appliance & licensed Dubai entity |
