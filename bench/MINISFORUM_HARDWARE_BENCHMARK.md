# Minisforum UM790 Pro Bare-Metal Bring-Up & Benchmark Report (Session S1)

> [!IMPORTANT]
> **Raw Evidence Provenance (Rule 1 Compliant):** Every hardware specification, latency, throughput, thermal, power, and accuracy metric in this report was physically executed on `mo237@100.122.195.39` (`agentsvps`, Micro Computer Venus series F7BSC / Minisforum UM790 Pro) on **8 December 2026** and traces directly to raw captured logs in [`bench/raw/`](raw/).

**Dubai Create AI Agents Championship 2026–2027**  
**Founder & Principal Systems Architect:** Mohamed Fathy, BPharm — Licensed Pharmacist (Egypt & Germany) & Systems Architect  
**Executing Host:** `Micro Computer (HK) Tech Limited` — `Venus series` (`F7BSC`, BIOS `1.09`)  
**Operating System:** Ubuntu 24.04.5 LTS (`Linux 6.8.0-151-generic #151-Ubuntu SMP PREEMPT_DYNAMIC x86_64`)  
**Bare-Metal UM790 Pro Verified:** **YES (Raw Linux Logs Captured in `bench/raw/`)**  
**Machine-Readable Telemetry:** [`bench/results_minisforum_um790pro.json`](results_minisforum_um790pro.json)

---

## 1. Verified Bare-Metal Hardware Provenance

Source logs: [`bench/raw/um790_hardware_provenance.txt`](raw/um790_hardware_provenance.txt), [`bench/raw/um790_gpu_thermal_memory.txt`](raw/um790_gpu_thermal_memory.txt), [`bench/raw/um790_post_stress_thermals.txt`](raw/um790_post_stress_thermals.txt).

| Component | Verified Physical Hardware | Raw Evidence |
|:---|:---|:---|
| **Chassis / Board** | Micro Computer (HK) Tech Limited — `Venus series` (`F7BSC`, BIOS `1.09`) | `um790_hardware_provenance.txt` |
| **Processor (CPU)** | **AMD Ryzen 9 7940HS w/ Radeon 780M Graphics** (8 Cores / 16 Threads, 400–5263 MHz, AVX-512 BF16/VNNI, 16 MiB L3) | `lscpu` |
| **Integrated GPU** | **AMD/ATI Phoenix1 (`1002:15bf`, rev `c1`)** — Radeon 780M (`amdgpu` kernel driver, RADV Phoenix) | `lspci`, `uevent` |
| **Physical RAM + BIOS UMA VRAM** | **32 GB Physical Total** = **15.4 GiB Linux System RAM** (`MemTotal: 16149036 kB`) + **16.0 GiB BIOS UMA Dedicated VRAM** (`mem_info_vram_total: 17179869184`) + 7.7 GiB GTT (`8268304384`) | `/proc/meminfo`, `/sys/class/drm/card0/device/mem_info_*` |
| **NVMe Storage** | **Kingston `OM8PGP41024N-A0`** (953.9 GiB / 1 TB NVMe SSD) | `lsblk` |
| **Idle Thermals & Power** | CPU (`k10temp`) **29.6°C** · GPU (`amdgpu`) **27.0°C** · NVMe **31.9°C** · Power **8.12 W** | `um790_gpu_thermal_memory.txt` |
| **Under-Load Thermals & Power** | CPU (`k10temp`) **72.4°C** · GPU (`amdgpu`) **58.0°C** · NVMe **28.9°C** · Power **62.13 W** | `um790_post_stress_thermals.txt` |

> [!NOTE]
> **Hardware Configuration Finding (Ollama Vulkan iGPU):** Ollama `0.40.14` systemd logs (`um790_gpu_thermal_memory.txt`) show `dropping integrated GPU; to enable, set OLLAMA_IGPU_ENABLE=1` for `Vulkan0: AMD Radeon 780M Graphics (RADV PHOENIX)`. All Ollama LLM benchmarks below therefore transparently report **CPU AVX-512** execution on the Ryzen 9 7940HS. Enabling `OLLAMA_IGPU_ENABLE=1` in `/etc/systemd/system/ollama.service.d/override.conf` (with `sudo`) will unlock the 16 GiB Radeon 780M Vulkan VRAM in Session S6/S8.

---

## 2. Native Linux C99 Build & Full Test Suite

Source log: [`bench/raw/um790_make_test.log`](raw/um790_make_test.log).

- Command: `make clean && make all && make test`
- Compiler flags: Strict ISO C99 (`-std=c99 -Wall -Wextra -Werror -O2`)
- Shared library built: `build/libdubai_adapters.so`
- Result: **PASS (Exit Code 0)** across all C99 adapter binaries, MCP interop, HUD telemetry, GBNF verifier, Golden smoke, Pilot, Traceability, Bridge, RAG, Voice, Scribe, Cockpit, and Civic suites.

---

## 3. Real Local LLM Benchmark: `qwen2.5:7b-instruct-q4_K_M` (100 Trials)

Source logs: [`bench/raw/um790_qwen25_100trial_bench.json`](raw/um790_qwen25_100trial_bench.json), [`bench/raw/um790_ollama_e2e_c99.log`](raw/um790_ollama_e2e_c99.log).

- **Model:** `qwen2.5:7b-instruct-q4_K_M` (4.7 GB, digest `845dbda0ea48`)
- **Backend:** Ollama `0.40.14` (CPU AVX-512 on Ryzen 9 7940HS)
- **Protocol:** 100 real LLM generations (50 unconstrained vs. 50 Ollama structured JSON schema constrained) evaluated by `TaryaqToolCallVerifier.validate_payload()` across Taryaq's 5 native tools (`med_lookup`, `interaction_check`, `claim_scrub`, `human_override`, `commit_audit`).

| Metric | Unconstrained (50 Trials) | Structured JSON Schema (50 Trials) | Delta |
|:---|:---:|:---:|:---:|
| **Valid Tool-Call Invocations** | **9 / 50 (18.0%)** | **50 / 50 (100.0%)** | **+82.0 pp** |
| **Schema / Markdown Fence Failures** | **41 / 50** (` ```json ... ``` ` & drift) | **0 / 50** | **-100% failures** |
| **Mean Prompt Prefill Speed** | **715.70 tok/s** | **735.79 tok/s** | +2.8% |
| **Mean Token Generation Speed** | **13.07 tok/s** | **13.38 tok/s** | +2.4% |
| **Mean Wall Latency / Tool Call** | **3,295.87 ms** | **3,002.47 ms** | -293.4 ms |

- **Additional Live E2E Finding (`um790_ollama_e2e_c99.log`):** Without structured schema constraints, `OpenRouterAgentEngine(provider="ollama")` let Qwen 2.5 7B drop `Clarithromycin` and invent `egfr=45.0` on a prompt stating `eGFR 22` + `Colchicine` + `Clarithromycin`. This empirically confirms the Session S6 priority: enforce strict JSON schema / enum-constrained tool arguments everywhere an LLM calls a C99 safety kernel.

---

## 4. Real `laya 0.4.29`, `whisper-cli`, and `piper-tts` Benchmarks

### 4.1 Real `laya 0.4.29` Arabic / English Triage (`~/laya-env`)
Source logs: [`bench/raw/um790_laya_probe.log`](raw/um790_laya_probe.log), [`bench/raw/um790_laya_triage_bench.json`](raw/um790_laya_triage_bench.json).
- **Models Routed:** `convaiinnovations/laya` (English) and `convaiinnovations/laya/multilingual` (Arabic).
- **Zero-Shot Dubai 3-Agent Triage (10 Cases: 6 EN, 4 AR):**
  - **Accuracy:** **6 / 10 (60.0%)** (Arabic 3/4 = 75.0%; English 3/6 = 50.0%; misrouted Arabic clinical gout case to `nibras_personal`).
  - **Warm Latency:** **93.47–101.15 ms** (multilingual) and **288.47–310.22 ms** (English); mean **197.75 ms**.
  - **Calibration Warning:** Laya emitted `RuntimeWarning: this checkpoint ships invalid temperatures or values outside [0.5, 5]... Treat confidence from the affected entries as uncalibrated.`
- **Engineering Decision:** Zero-shot `laya 0.4.29` is **not** wired into the clinical safety path; `Qwen 2.5 7B` + deterministic C99 remains the canonical stack (ADR-003) until domain fine-tuning is evaluated.

### 4.2 Real `whisper-cli` STT (`ggml-large-v3-turbo-q5_0.bin`, 573.4 MB)
Source logs: [`bench/raw/um790_whisper_jfk.log`](raw/um790_whisper_jfk.log), [`bench/raw/um790_whisper_ar_roundtrip.log`](raw/um790_whisper_ar_roundtrip.log).
- **English (`jfk.wav`, 11.0s, 8 AVX-512 threads):** Total time **8,071.11 ms** (**0.73× real-time**), exact transcription.
- **Arabic Round-Trip (real Piper `ar_JO-kareem-medium` 7.6s clinical warning WAV, `-l ar`):** Total time **22,535.27 ms** (ran concurrently with Qwen 2.5 benchmark), transcribed Arabic warning (`تحذير سرير حاد تداخل دوائم ميت بين كوشيسين وكلاريث روميسين`).

### 4.3 Real `piper-tts` Neural ONNX Voices (`~/piper`)
Source log: [`bench/raw/um790_piper_tts_verify.log`](raw/um790_piper_tts_verify.log).
- **Arabic (`ar_JO-kareem-medium.onnx`, 61 MB):** `engine="piper"`, **`tts_real_speech: true`**, **336,544 bytes** (7.63s 22.05 kHz WAV), latency **3,588.5 ms** (under concurrent CPU load).
- **English (`en_US-lessac-medium.onnx`, 61 MB):** `engine="piper"`, **`tts_real_speech: true`**, **284,832 bytes** (6.46s 22.05 kHz WAV), latency **1,384.1 ms**.

---

## 5. Bare-Metal Concurrency & FadeMem Stress Test (`tools/hardware_stress_test.py`)

Source logs: [`bench/raw/um790_stress_test.log`](raw/um790_stress_test.log), [`bench/results_minisforum_um790pro.json`](results_minisforum_um790pro.json).

| Battery | Measured Result on UM790 Pro | Target | Status |
|:---|:---|:---|:---:|
| **Battery 1: 50 Concurrent Requests** | **50/50 PASS** · **72.27 req/s** · **691.82 ms** wall · **0 SQLite locks** · **HMAC-SHA256 intact (50 records)** · P50 **634.16 ms** / P95 **649.22 ms** | 100% pass, 0 locks | **PASS** |
| **Battery 2: 10 Dialect Inputs** | Mean C99 `taryaq_verify_rx` latency **9.8 µs** *(preliminary heuristic check; held-out pharmacist set scheduled for S8)* | < 50 µs | **PASS** |
| **Battery 3: 10,055-Token FadeMem** | **97% token reduction** (10,055 → 231 tokens) · **10/10 pinned rules preserved** · **0.1683 ms** C99 latency · **+0 KB RSS delta** | > 85% reduction, < 2 ms | **PASS** |
| **Total Stress Suite Wall Time** | **732.79 ms** | — | **PASS** |

---

## 6. Regulatory Design Alignment

The UM790 Pro local stack is **engineered to align with UAE PDPL (Federal Decree-Law No. 45/2021) and DESC ISR v3.1** via local loopback execution, SHA-256 patient pseudonymization, HMAC-SHA256 audit chaining, and Strict ISO C99 (`-std=c99 -Wall -Wextra -Werror -O2`) deterministic verification kernels. Formal third-party compliance certification has not yet been conducted.
