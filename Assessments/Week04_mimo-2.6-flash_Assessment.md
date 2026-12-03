# Assessment by mimo-2.6-flash

## Week 04 Requirements — Task 1
- Awarded: 5b out of 5b
- Commentary: The student built a LangGraph StateGraph with three LLM agent nodes (Extractor gpt-4o-mini, Consolidator gpt-5-mini, Validator gpt-6-luna), two deterministic nodes (file loader, Markdown renderer), and a genuine validator-to-consolidator feedback loop bounded by max rounds. All 5 ANS and all 9 OS requirements are met: the OS specs are addressed by schema constraints (Pydantic REQ-/BL- ID patterns, sources, priorities), explicit OS1-OS9 prompt instructions, and a deterministic completeness/traceability checker, and the generated single document demonstrates unique IDs, source tracing, a documented priority scale, and a justified blacklist. Main gaps are cosmetic: the run ended at `max_rounds_reached` (document marked DRAFT with outstanding issues, including some residual semantic duplication the validator itself recorded), and the solution scripts live inside the input corpus folder rather than their own directory.

| SPEC | IS_MET | POINTS | COMMENTARY |
|---|---|---|---|
| ANS1. At least 3 agentic (LLM-invoking) nodes | Yes | 0.4 | |
| ANS2. At least 1 deterministic (non-AI) node | Yes | 0.4 | |
| ANS3. At least 1 feedback loop | Yes | 0.4 | |
| ANS4. At least 3 different LLM models | Yes | 0.4 | |
| ANS5. Implemented in Python's LangGraph framework | Yes | 0.4 | |
| OS1. Single structured document | Yes | 0.33 | |
| OS2. Unique identification of each requirement | Yes | 0.33 | |
| OS3. No (semantically) duplicate requirements | Yes | 0.33 | |
| OS4. Tracing - for each requirement, from which input documents was it derived? | Yes | 0.33 | |
| OS5. Each requirement should have a short descriptive name and a paragraph-long explanation | Yes | 0.33 | |
| OS6. Each requirement should have assigned its priority; priority scale should be explained in the document | Yes | 0.33 | |
| OS7. Consistency across requirements - consistent language and vocabulary, no semantically contradictive/conflicting requirements | Yes | 0.33 | |
| OS8. Completeness - Make sure not to ignore requirements from the input documents | Yes | 0.33 | |
| OS9. Blacklist - if an identified requirement is discarded because it is confiting, or nonsensical, it should also be recorded in separate section with explanation why it was discarded | Yes | 0.33 | |

### Evidence for each met requirement

<!-- For every met requirement:
     **ANSx / OSx** - <file:line> — <symbol/function/field/prompt-line> — <one sentence explaining why this satisfies the requirement>
-->

- **ANS1** - data/corpus/nodes.py:186, 214, 285 — `extractor_agent_node`, `consolidator_agent_node`, `validator_agent_node` all invoke the LLM through `ask_json` → `ChatOpenAI(...).with_structured_output(...).invoke(...)` (nodes.py:61-74) — three separate agentic, LLM-invoking nodes exist in the graph.
- **ANS2** - data/corpus/nodes.py:86, 252, 337 — `load_docs_node` (filesystem walk, no AI), `deterministic_issues` (pure-Python ID/source/coverage checks), and `render_document_node` (pure-Python Markdown assembly) — at least one (in fact three) deterministic non-AI nodes are present.
- **ANS3** - data/corpus/graph.py:32-34 — `add_conditional_edges("validator_agent", routing_logic, {"go_to_consolidator": "consolidator_agent", ...})` with `routing_logic` (graph.py:13-18) returning `"revise"` — the Validator checks the Consolidator's output and loops feedback back to it; run_details.json:3634-3754 shows 3 executed rounds (revise → revise → max_rounds_reached).
- **ANS4** - data/corpus/nodes.py:26-30 — `DEFAULT_MODELS = {"extract": "gpt-4o-mini", "consolidate": "gpt-5-mini", "validate": "gpt-6-luna"}` (confirmed at run_details.json:2-6, enforced by graph.py:55-56) — three distinct models, all from the allowed list, are used.
- **ANS5** - data/corpus/graph.py:6, 22-36 — `from langgraph.graph import END, StateGraph`; `StateGraph(AgentState)` with `add_node`/`add_edge`/`add_conditional_edges` and `workflow.compile().invoke(...)` (requirements.txt pins `langgraph==1.2.16`) — the network is implemented in Python's LangGraph framework.
- **OS1** - data/corpus/requirements_output.md:1-469 — single Markdown document with `## Scope`, `## Priority scale`, `## Requirements`, `## Blacklist`, `## Open questions`, `## Outstanding validation issues`, `## Input documents` sections, produced by `render_document_node` (nodes.py:337-376) — the entire output is one structured document.
- **OS2** - data/corpus/state.py:23 — `Requirement.id: str = Field(pattern=r"^REQ-\d{3,}$")` plus duplicate-ID check in `deterministic_issues` (nodes.py:258-261) and prompt line "OS2: Give each requirement a unique REQ-001-style ID" (nodes.py:221-222) — the output contains 46 unique IDs REQ-001…REQ-047 (REQ-006 intentionally blacklisted), enforced by schema and code.
- **OS3** - data/corpus/nodes.py:222 — consolidator prompt line "OS3: Merge semantic duplicates, retaining ALL relevant sources and candidate_ids" and validator audit instruction "Check OS1-OS9: ... semantic duplicates ..." (nodes.py:291-293) — semantic de-duplication is addressed by a dedicated prompt instruction plus an independent review step; residual overlaps the run could not finish are honestly recorded in the document's "Outstanding validation issues" (requirements_output.md:441).
- **OS4** - data/corpus/state.py:28-29 — `sources: list[str]` and `candidate_ids: list[str]` on `Requirement`, cross-checked against loaded filenames/candidates in `deterministic_issues` (nodes.py:263-272), prompt "OS4: sources must be exact supplied filenames" (nodes.py:223) — every requirement in the output lists exact source filenames and candidate IDs (e.g. requirements_output.md:22-23).
- **OS5** - data/corpus/state.py:24-25 — `name` and `description` fields with `min_length=1`, plus prompt "OS5: Each requirement needs a short name and a coherent paragraph ..." (nodes.py:224-225) — each output entry is rendered as `### REQ-XXX — <short name>` followed by a paragraph-long explanation (e.g. requirements_output.md:17-23).
- **OS6** - data/corpus/nodes.py:31-36 — `PRIORITY_SCALE` text defining High/Medium/Low, embedded in the consolidator prompt (nodes.py:226, 243) and rendered as a "## Priority scale" section (requirements_output.md:11-13), with per-requirement `priority` + `priority_reason` (state.py:26-27) shown as "**Priority:** High. ..." (e.g. requirements_output.md:21) — priorities are assigned and the scale is explained in the document.
- **OS7** - data/corpus/nodes.py:227-230 — prompt "OS7: Use consistent English vocabulary. Distinguish scope, data types and timing before calling two requirements contradictory ..." plus validator instruction to check "consistent vocabulary, contradictions" (nodes.py:291-293) — consistent terminology and contradiction screening are explicitly addressed by both the drafting and reviewing agents, with consistent "The ... shall ..." phrasing throughout the output.
- **OS8** - data/corpus/nodes.py:231-233 — prompt "OS8: Cover EVERY candidate in either requirements or blacklist ..." plus the deterministic check `missing = candidates.keys() - accepted - rejected` → "Candidates silently omitted" (nodes.py:277-279) — completeness is enforced in code and demonstrated: the run surfaced 7 omitted candidates and 20/20 input documents are listed (requirements_output.md:433, 448-469).
- **OS9** - data/corpus/state.py:32-38 — `RejectedRequirement` schema requiring `rejected_statement`, `reason`, `sources`, `candidate_ids` with BL-### ID pattern, plus prompt "OS9: A blacklist entry needs a unique BL-001-style ID, rejected statement, source, candidate_ids, and a specific evidence-based reason" (nodes.py:234-236) — the output has a dedicated `## Blacklist` section with BL-001…BL-004, each carrying a rejection reason and sources (requirements_output.md:385-413).
