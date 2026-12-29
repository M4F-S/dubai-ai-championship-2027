# START HERE — Google Drive Project Mirror (`Dubai_AI_Championship_2027`)

**Last Updated:** 29 December 2026 (Session S2 Executive Alignment)  
**Submission Deadline:** **31 January 2027** (Internal Submit Gate: **29 January 2027**)

> **IMPORTANT FOR GEMINI CHAT AGENT & HUMAN REVIEWERS:**  
> Ignore older root-level folders from Oct/Nov 2026 (`adapters/`, `bridge/`, `Dubai_AI_Championship_2027/`, `_quarantine/`).  
> The **live, authoritative copies of all 4 repositories** are synced inside:
> **`darwin_mohameds-Laptop_live/`**

---

## 1. Where Each Authoritative Repository Lives in This Drive Folder

1. **Master Orchestrator, Ratified ADRs & Team Playbooks:**
   - Drive Path: `darwin_mohameds-Laptop_live/Dubai/`
   - GitHub: `https://github.com/M4F-S/dubai-ai-championship-2027`
   - **Read First:**
     - `darwin_mohameds-Laptop_live/Dubai/docs/team/00_START_HERE.md`
     - `darwin_mohameds-Laptop_live/Dubai/docs/team/BRIEF_GEMINI_OPS_AGENT.md` *(Gemini Chat Agent's exact non-coding assignments)*
     - `darwin_mohameds-Laptop_live/Dubai/docs/team/BRIEF_MOHAMED_TARYAQ_AND_MASTER.md`
     - `darwin_mohameds-Laptop_live/Dubai/docs/ADR_RATIFIED_DECISIONS_2026.md` (`ADR-001` through `ADR-009`)
     - `darwin_mohameds-Laptop_live/Dubai/docs/02_ARCHITECTURE_AND_CONTRACT.md` (Contract `v1.1` + Mandatory Quote-Then-Compute)
     - `darwin_mohameds-Laptop_live/Dubai/docs/03_ROADMAP.md` (Re-baselined Sprints A–E & Gates G1–G4)

2. **Track 1 — TARYAQ (Best Societal AI Agent · Clinical & Pharmacovigilance · Owner: Mohamed Fathy):**
   - Drive Path: `darwin_mohameds-Laptop_live/taryaq-agent/`
   - GitHub: `https://github.com/M4F-S/taryaq-agent`
   - Sprint Brief: `darwin_mohameds-Laptop_live/taryaq-agent/docs/05_SPRINT_BRIEF.md`

3. **Track 2 — QALA (Best Business AI Agent · Enterprise Trade, FinOps & `PINT-AE` · Owner: Colleague 1):**
   - Drive Path: `darwin_mohameds-Laptop_live/qala-agent/`
   - GitHub: `https://github.com/M4F-S/qala-agent`
   - Sprint Brief: `darwin_mohameds-Laptop_live/qala-agent/docs/05_SPRINT_BRIEF.md`

4. **Track 3 — NIBRAS (Best Personal AI Agent · Civic Navigator, Family Vault & Bi-Temporal Memory · Owner: Colleague 2):**
   - Drive Path: `darwin_mohameds-Laptop_live/nibras-agent/`
   - GitHub: `https://github.com/M4F-S/nibras-agent`
   - Sprint Brief: `darwin_mohameds-Laptop_live/nibras-agent/docs/05_SPRINT_BRIEF.md`

---

## 2. Operating Rules for Gemini Chat Agent
1. **GitHub is the source of truth for code; Google Drive is a read-only mirror** updated automatically by `scripts/daily_rclone_backup.sh`. Do not ask teammates to edit code inside Google Drive.
2. **Your immediate priority tasks (due 30–31 Dec 2026)** are detailed in `darwin_mohameds-Laptop_live/Dubai/docs/team/BRIEF_GEMINI_OPS_AGENT.md`:
   - **Task 1 (Registration Verification):** Verify on the DCDE portal (`dubaichamberdigital.com/en/create-ai-agents`) that Mohamed's single registered account can submit **3 separate applications** across Societal (`Taryaq`), Business (`Qala`), and Personal (`Nibras`), confirm exact team-member listing rules, and produce a 1-page Submission Requirements Checklist.
   - **Task 2 (Domain Finalization):** Review `ADR-009` — choose 1 new umbrella domain (`dubaisovereign.com` [\$0 via Hostinger free domain voucher], `sovereignagents.ae`, or `gomaa.ae` / `gomaa.ai`) while keeping `dubai.42berlinaiclub.de` active as a redirect.
   - **Task 3 (Ongoing Ops):** Weekly Gate traffic-light reviews (`G1` 3 Jan, `G2` 10 Jan, `G3` 18 Jan, `G4` 24 Jan), daily standup summaries, and drafting the 3 pitch decks + 3 (2.5-min) demo video scripts strictly from verified numbers in `bench/raw/` and `NUMBER_TRACEABILITY_MATRIX.md`.
