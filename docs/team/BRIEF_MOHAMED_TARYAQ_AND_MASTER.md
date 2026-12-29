# Brief — Mohamed Fathy (Lead): `taryaq-agent` + `Dubai` Orchestrator

You carry the critical path: the shared kit the colleagues build on, the Taryaq flagship, and integration. **Biggest risk: overload.** Hand every non-code task to the Gemini Ops agent.

## Sprint A — 28 Dec → G1 (Sat 3 Jan)
| # | Task | Where | Done when |
| :--- | :--- | :--- | :--- |
| A1 | **Team access:** invite both colleagues to their repos; decide public vs private (see "Open decisions" below); add branch protection on `main` | GitHub | Both colleagues have pushed a branch |
| A2 | **Merge `TODO-1.2`** (`feat/todo-1-2-calculators-statutory-unification`, `a0a9aa7`) via PR | `taryaq-agent` | Merged on `main`; `cargo test` green |
| A3 | **Fix the false 998 alarm:** `"عوار"`/`"نغز"` alone must not trigger cardiac. Require a chest/left-arm/jaw location word, or a red-flag combination (sweating, breathlessness) | `taryaq-agent/src/trimodal/companion.rs:203-207` | New tests: `"عندي عوار في صبعي"` → no 998; `"عوار في صدري وعرق"` → 998 |
| A4 | **Remove fabricated defaults:** missing vitals/labs/DDx → `Not documented` + abstain on renally-cleared drugs | `taryaq-agent/src/trimodal/copilot.rs:341-365, 458` | Test: transcript without labs → no eGFR value, verdict `REVIEW_REQUIRED` for renal drugs |
| A5 | **One DHA SN 03/2019 rule:** pick the authoritative text, encode it once, delete the other two | taryaq SQLite + `PROJECT_GLOBAL_RULES.md` | Single rule ID cited everywhere |
| A6 | **GPU + model head-to-head (29–30 Dec):** `OLLAMA_IGPU_ENABLE=1`; same 100-trial harness on `Qwen 2.5 7B` vs `Qwen3-8B`; scoring per ADR-006 | UM790 Pro, `bench/raw/` | ADR-006a written with raw logs |
| A7 | **Contract v1.1 + QTC kit (by 31 Dec):** `scripts/contract_conformance.sh <port>` + reference QTC normalizer and test vectors (Contract §5) | `Dubai/scripts/`, `Dubai/docs/` | Both colleagues told: "kit ready" |
| A8 | **TODO-0.9 / 0.10:** archive contradictory docs, remove Google Fonts, fix the Mac backup (Full Disk Access) | `Dubai` | Drive heartbeat shows today's date |

## Sprint B — 4 → G2 (Sat 10 Jan)
- `taryaq serve --port 8091` (axum) implementing Contract v1.1 with QTC on every LLM-provenance tool (`TODO-1.5` daemon part).
- The pure-C99 fast path **also** checks the live SQLite delta of pharmacist-approved quarantine items, so approvals take effect without a rebuild.

## Sprint C — 11 → G3 (Sun 18 Jan)
- **Honest trace-linked scribe** (`TODO-1.4`): each SOAP line carries a `source_span`.
- **3+ drug cumulative rules:** Triple Whammy (ACEi/ARB + diuretic + NSAID); QT and anticholinergic burden summed across drugs.
- **NABIDH-ready FHIR R4 Bundle + CDS Hooks `medication-prescribe` card.** Validate against the FHIR R4 JSON schema offline.
- Minimal cited guideline RAG (`TODO-1.3`): KDIGO + DHA first.

## Sprint D — 19 → G4 (Sat 24 Jan)
- **Thin bridge (`TODO-3.1`):** `Dubai/bridge` calls only the 3 daemons plus Ollama. Delete the Python domain clones listed in ADR-004.
- **Next.js PWA (`TODO-3.2`):** `output: 'export'`, local fonts, `.wasm`, one shell with three track entry points.
- **Domain + tunnel (`TODO-3.3`):** once the domain is chosen.
- **Taryaq 100-case held-out eval (`TODO-1.6`)**; colleague evals reviewed.

## Sprint E — 25 → 29 Jan
Cable-pull certification, 3 decks, 3 videos (Gemini drafts, you approve), submit.

## Open Decisions Only You Can Make
1. **Domain name** (see Gemini brief §2).
2. **Repo visibility:** all 4 repos are currently **public** with no collaborators. Recommendation: make them private until submission (protects strategy and the "original work" rule; judges get invited or the repos go public at submission).
3. **Colleague GitHub usernames and emails** for invites and the Drive share.
