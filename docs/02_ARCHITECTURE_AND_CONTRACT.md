# 02 — Master Architecture & Frozen Cross-Repo Contract (`v1.0`)

**Applies to:** `Dubai` (Master Orchestrator), `taryaq-agent`, `qala-agent`, `nibras-agent`  
**Status:** **FROZEN CONTRACT FOR ALL HUMAN COLLEAGUES & AI SESSIONS**

---

## 1. Single Source of Truth per Agent (`ADR-001`)
```text
[Agent Repo SQLite Source DB]  (every row: rule_id, citation, source_url, sha256)
            │
            ▼  (build-time codegen)
[Pure ISO C99 Evaluator]       (zero OS/network syscalls, -std=c99 -Wall -Wextra -Werror -O2)
      ├──▶ Compiled to native .a/.so inside Rust runtime (taryaq / qala / nibras)
      └──▶ Compiled via Emscripten (emcc -O3) to ~40KB .wasm for browser/PWA offline safety
            │
            ▼  (versioned JSON CLI + local HTTP daemon)
[Dubai Master Bridge + Ollama Qwen 2.5 7B (Structured JSON Schema)]
            │
            ▼
[Next.js Static Export PWA (iOS / Android / Web / Desktop)]
```

---

## 2. Frozen Service Port Allocation & Isolation
| Service | Production Port (Mini-PC) | Colleague Dev Test Port | Owner |
| :--- | :---: | :---: | :--- |
| `Dubai` Master Bridge + PWA | `8080` | — | `mo237` (Admin) |
| `taryaq` Clinical Daemon | `8091` | — | `mo237` (Medical Lead) |
| `qala` Business Daemon | `8092` | `18092` | `qala_dev` (Colleague 1) |
| `nibras` Personal Daemon | `8093` | `18093` | `nibras_dev` (Colleague 2) |
| Shared Ollama (`Qwen 2.5 7B`) | `11434` (loopback) | `11434` (shared read/API) | System service (`OLLAMA_IGPU_ENABLE=1`) |

---

## 3. Mandatory CLI & HTTP JSON Contract (`contract_version: "1.0"`)

Every standalone agent binary (`taryaq`, `qala`, `nibras`) MUST support:
1. **CLI JSON mode:** `<agent> --json <command> [args]` (prints exactly one valid JSON object to `stdout`, exit `0` on valid evaluation, non-zero only on runtime error).
2. **Local HTTP Daemon mode:** `<agent> serve --host 127.0.0.1 --port <PORT>` exposing:
   * `GET /v1/health` → `{ "contract_version": "1.0", "agent": "<name>", "status": "ok", "c99_loaded": true, "db_rows": {...}, "rules_sha256": "..." }`
   * `GET /v1/capabilities` → List of supported tools with MCP-compatible annotations (`readOnlyHint`, `destructiveHint`, JSON input schema, and enum constraints).
   * `POST /v1/execute` → Request `{ "tool": "...", "session_id": "...", "arguments": {...} }`
     * Response envelope:
       ```json
       {
         "contract_version": "1.0",
         "agent": "taryaq | qala | nibras",
         "tool": "string",
         "verdict": "SAFE | WARN | BLOCK | REVIEW_REQUIRED",
         "latency_us": 18.4,
         "result": {},
         "citations": [
           { "doc_id": "...", "section": "...", "passage_sha256": "..." }
         ],
         "audit_record_sha256": "..."
       }
       ```

---

## 4. Pure-C99 `.wasm` & Future Physical AI Gadget Boundary
To guarantee all 3 agents run on **iOS, Android, Web, Desktop** (`PRD §6`) AND port cleanly to future **Physical AI Hardware Gadgets** (e.g., ARM64/RISC-V/NPU ambient pods):
1. Pure deterministic C99 evaluators MUST NOT call `libcurl`, `fopen`, `fork`, or POSIX sockets—all inputs pass by struct/buffer so `emcc` compiles them to `.wasm` with zero changes.
2. Transport protocols (HTTP/SSE/MCP today; optional `tonic` gRPC or `nanopb` Protobuf for physical microphone/NFC hardware pods in Phase 2) remain thin wrappers around the exact same Rust/C99 core.
