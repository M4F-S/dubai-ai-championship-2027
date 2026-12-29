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


---

## 5. Quote-Then-Compute (QTC) — Contract `v1.1` Addendum (ADR-006, 27 Dec 2026)

`v1.1` is backward-compatible with `v1.0`. Deterministic callers (CLI, tests, the UI's manual forms) can still send plain `arguments`. **Any argument that came from an LLM MUST arrive with evidence.**

### 5.1 Request
```json
{
  "tool": "check_interaction",
  "session_id": "...",
  "arguments": { "drugs": ["colchicine", "clarithromycin"], "egfr": 22 },
  "provenance": "llm",
  "source_text": "<the exact user/document text the LLM read>",
  "evidence": {
    "drugs[0]": "Colchicine 0.5mg BID",
    "drugs[1]": "clarithromycin 500 twice daily",
    "egfr": "eGFR 22"
  }
}
```

### 5.2 Daemon verification rules (deterministic, inside the agent repo)
1. Each field listed as `requires_evidence` in `GET /v1/capabilities` must have an `evidence` entry whenever `provenance == "llm"`.
2. **Normalize** both `source_text` and the quote the same way: Unicode NFKC, lowercase Latin text, collapse whitespace, Arabic-Indic digits → ASCII (`٢٢` → `22`), Arabic letter normalization (`أإآ→ا`, `ى→ي`, `ة→ه`), and strip tatweel/diacritics.
3. The normalized quote must be a **substring** of the normalized `source_text`.
4. **Numeric fields:** the argument value must appear as a number inside the quote (exact match after unit-free parsing; `22.0 == 22`).
5. **Entity fields** (drug, IBAN, Emirates ID, party name): the canonical value or one of its registered synonyms must appear inside the quote.
6. **Completeness check:** For list fields, the daemon also scans `source_text` for known entities in its own dictionary (drug names, IBAN patterns, etc.). An entity found in the text but missing from the arguments is a **dropped item**.
7. **Any failure** sets `verdict: "REVIEW_REQUIRED"`, adds `result.qtc = { "verified": false, "unverified_fields": [...], "dropped_items": [...] }`, and **stops the computation** (fail-closed). On success, it adds `result.qtc = { "verified": true }`.

### 5.3 Conformance
Each agent repo ships `tests/qtc_conformance` with at least these cases: correct quote passes; a hallucinated number fails (`egfr: 45` against "eGFR 22"); a missing quote fails; a dropped list item is detected; Arabic-Indic digits pass. Running `scripts/contract_conformance.sh <port>` in `Dubai` against a live daemon must return exit `0`.
