# Local macOS Functional & Concurrency Stress-Test Report (Sprint-19 / M-19)

> [!IMPORTANT]
> **Retraction & Provenance Correction (Session S0):** A prior revision of this file on PR #22 erroneously carried hardcoded Minisforum UM790 Pro hardware metadata, storage/thermal specs, and a bare-metal certification block while actually executing on macOS in deterministic C99 + Python bridge mode (without LLM, STT, or TTS inference). Those unverified hardware claims and the signed declaration have been retracted. The real SQLite WAL / socket listen-backlog concurrency fixes remain verified below. Genuine bare-metal Linux benchmarks and raw hardware logs from the Minisforum UM790 Pro (`mo237@100.122.195.39`) will be captured in a separate Session S1 PR.

**Dubai Create AI Agents Championship 2026–2027**  
**Founder & Principal Systems Architect:** Mohamed Fathy, BPharm — Licensed Pharmacist (Egypt & Germany) & Systems Architect  
**Detected Executing Host:** `Mac14,2` — Apple M2 (8 logical cores), 8.0 GB RAM, `Darwin 27.2.0` (`arm64`)  
**Execution Mode:** Deterministic C99 safety kernels + Python HTTP/SQLite bridge (`provider="deterministic"`, **no LLM, STT, or TTS**)  
**Network Scope:** Local Loopback (`127.0.0.1`)  
**Bare-Metal UM790 Pro Verified:** **NO (Pending Session S1 Linux bring-up)**  
**Machine-Readable Telemetry:** [`bench/results_minisforum_um790pro.json`](results_minisforum_um790pro.json)

---

## 1. Scope & Honest Summary

This report records a **local macOS functional stress test** validating the Sprint-19 concurrency and memory fixes:
1. **50-Request Concurrency Burst Stress:** Validating SQLite Write-Ahead Logging (`PRAGMA journal_mode=WAL`, `busy_timeout=30000`), `ThreadingHTTPServer.request_queue_size = 128`, and mutex-locked HMAC-SHA256 audit ledger chaining under 50 concurrent client threads.
2. **10-Case Colloquial Input Stress Check:** Exercising the rule-based Arabic/English scribe regex parser and C99 pharmacovigilance intercept (`taryaq_verify_rx`). *Note: This is a preliminary heuristic functional check, not a held-out clinical safety evaluation; a pharmacist-validated held-out safety set is scheduled for Session S8.*
3. **10,000-Token FadeMem Biological Memory Decay Stress:** Validating the C99 `step_fademem` decay kernel with Darwin/Linux normalized RSS tracking (`ru_maxrss` converted from bytes to KB on Darwin).

---

## 2. Detected Host Environment

| Component | Detected Value (`tools/hardware_stress_test.py`) |
|:---|:---|
| **System Model** | `Mac14,2` |
| **Processor (CPU)** | Apple M2 (8 logical cores, `arm64`) |
| **System Memory (RAM)** | 8.0 GB |
| **Operating System** | `Darwin 27.2.0` (`darwin`) |
| **Execution Mode** | Deterministic C99 + Python bridge only (no LLM/STT/TTS) |
| **Regulatory Alignment** | Engineered to align with UAE PDPL / DESC ISR v3.1 |

---

## 3. Battery 1: Concurrency Burst & SQLite WAL Stress Test

### Test Protocol
- **Concurrency Target:** 50 concurrent client threads dispatched via `concurrent.futures.ThreadPoolExecutor`.
- **Workload Partition:**
  - 25 requests to `POST /api/clinical/soap/generate` with `commit=True` (SQLite `data/clinical_records.db`).
  - 25 requests to `POST /api/chat` with Server-Sent Events (SSE) streaming in deterministic C99 mode.
- **Concurrency Fixes Verified:**
  - `ThreadingHTTPServer.request_queue_size = 128`
  - SQLite `PRAGMA journal_mode=WAL;`, `PRAGMA synchronous=NORMAL;`, `PRAGMA busy_timeout=30000;`
  - Mutex-locked HMAC-SHA256 append pipeline for `taryaq_audit.jsonl`.

### Measured Results (macOS `Mac14,2`)

| Metric | Measured Value | Target | Status |
|:---|:---|:---|:---:|
| **Total Burst Requests** | 50 | 50 | **PASS** |
| **Successful Requests** | **50 / 50 (100.0%)** | 100.0% | **PASS** |
| **Failed Requests** | 0 (0.0%) | 0 | **PASS** |
| **SQLite Lock Contention Errors** | **0 errors** | 0 | **PASS** |
| **Wall-Clock Burst Time** | **833.35 ms** | < 2,500 ms | **PASS** |
| **Burst Throughput** | **60.0 req/s** | > 20 req/s | **PASS** |
| **Latency (Min / P50 / P95)** | 29.61 / 771.31 / 793.46 ms | P95 < 1,500 ms | **PASS** |
| **SQLite Notes Committed** | 25 records verified | 25 | **PASS** |
| **HMAC-SHA256 Audit Chain** | **Intact (50 records verified)** | Intact | **PASS** |

---

## 4. Battery 2: Preliminary Dialect Input Functional Check (10 Cases)

- **Scope:** Exercises heuristic Arabic/English keyword extraction and C99 `taryaq_verify_rx` call latency (mean **11.67 µs** on Apple M2).
- **Known Limitations (tracked for S2/S8):** Colchicine-in-dialysis monotherapy blocking and held-out clinical safety validation without lab-value inference are tracked in the post-S0 roadmap (`S2` class-based C99 formulary & `S8` held-out pharmacist safety benchmark).

---

## 5. Battery 3: FadeMem Memory Decay & 10,000-Token Budget Stress

| Metric | Measured Value | Target | Status |
|:---|:---|:---|:---:|
| **Total Ingested Raw Tokens** | **10,055 tokens** (89 nodes) | >= 10,000 tokens | **PASS** |
| **Active Context After Decay** | **231 tokens** | < 1,500 tokens | **PASS** |
| **Token Compression** | **97% reduction** | > 85% | **PASS** |
| **Pinned Statutory Rules** | **10 / 10 preserved** | 100% | **PASS** |
| **C99 FadeMem Execution Time** | **0.2562 ms** | < 2.0 ms | **PASS** |
| **RSS Memory Delta (KB)** | **+0 KB** (Darwin bytes->KB normalized) | Zero leak | **PASS** |

---

## 6. Regulatory Design Alignment (Not a Formal Compliance Audit)

| Framework | Engineering Design Alignment |
|:---|:---|
| **UAE Federal Decree-Law No. 45/2021 (PDPL)** | Engineered to align with data minimization and local pseudonymization (SHA-256 patient hashes, local loopback storage). |
| **DESC ISR v3.1** | Engineered to align with local-first cryptographic audit logging (HMAC-SHA256) and C99 path containment. |
| **DHA Circular SN 03/2019** | Implements deterministic 14-day initial window and 0.03%/day overdue claim penalty calculations. |
| **DLD Decree No. 43 of 2013** | Implements deterministic 5-tier rent-cap slab calculations. |
| **UAE Corporate Tax Decree 47/2022** | Implements deterministic 9% calculation above AED 375,000 taxable income. |

---

*Reproduce locally:*
```bash
python3 tools/hardware_stress_test.py
```
