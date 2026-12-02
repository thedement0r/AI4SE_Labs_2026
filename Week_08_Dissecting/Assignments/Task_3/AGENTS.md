# Repository instructions

Status: draft awaiting user review.

## Project and structure

This repository contains AI for Software Engineering lab assignments, implementations, and evidence. It has several independent Python tools rather than a shared application entry point. The root README contains only the repository name.

- `Week_03_Prompting/Assignments/`: prompting experiments, restaurant SQL evaluation scripts, datasets, and reports.
- `Week_04_Requirements/Task_1/`: requirements-refinement assignment; Python implementation and its requirements file are under `data/corpus/`.
- `Week_05_Designing/Tasks/`: architecture exercises, ADRs, input documents, and a design skill.
- `Week_06_Implementation/Assignments/`: repository chunking (Task_2), embeddings/search (Task_3), vector matching (Task_4), and a RAG coding agent (Task_5); `missing_code.json` defines target methods.
- `Week_08_Dissecting/`: coding-assistant exercises, existing local `AGENTS.md`, and `.agents/skills/code-review/SKILL.md`.
- `Assessments/`: lecturer/model assessment documents.
- `AI4SE_Playground/`: Git records a gitlink, but the directory is currently empty and no `.gitmodules` file is present. Do not assume its source or tests are available.

## Technologies and configuration

- Python scripts use argparse, pathlib, JSON, AST processing, and unittest; the SQL evaluation tools use SQLite and CSV.
- Week 4 uses LangGraph, langchain-openai, and Pydantic, pinned in its local `requirements.txt`.
- Week 6 Task_3 declares sentence-transformers, transformers, torch, and NumPy. It loads the CPU MiniLM model at the revision specified in `generate_embeddings.py` and produces 384-dimensional vectors.
- Task_5 includes Task_3's requirements and adds the OpenAI Python SDK and python-dotenv.
- Task_2 uses only the Python standard library. Its `Path.is_junction()` call requires Python 3.12 or later; older execution reports record Python 3.12.10.
- No shared package manifest, dependency lockfile, CI workflow, formatter/linter configuration, or repository-wide test runner was found. Generic tool entries in `.gitignore` do not establish that those tools are used.

## Installation and execution

Commands below are based on requirements files, CLI definitions, and task reports; they were not executed while preparing this document. Paths are relative to this Git root unless another working directory is stated. Use a suitable isolated Python environment for the task.

Install only the dependencies needed for the selected task:

```powershell
python -m pip install -r Week_04_Requirements/Task_1/data/corpus/requirements.txt
python -m pip install -r Week_06_Implementation/Assignments/Task_3/requirements.txt
python -m pip install -r Week_06_Implementation/Assignments/Task_5/requirements.txt
```

Week 4: from `Week_04_Requirements/Task_1/data/corpus/`, inspect options with `python graph.py --help`; use the execution example and exclusions in `REPORT.md` for the supplied corpus. Actual generation needs `OPENAI_API_KEY` and writes requirements/run output.

Week 6 commands from the Git root:

```powershell
python -B Week_06_Implementation/Assignments/Task_3/search_chunks.py --demo --offline --summary-only
python -B Week_06_Implementation/Assignments/Task_4/match_embeddings.py Week_06_Implementation/Assignments/Task_4/example_query_embedding.json --top-k 5
```

Search needs the cached model revision; omit `--offline` to allow its download. Vector matching uses the existing storage and dependencies without loading model weights.

These commands require a populated, suitable `AI4SE_Playground` checkout and must not be run against the current empty directory:

```powershell
python -B Week_06_Implementation/Assignments/Task_2/chunk_repository.py AI4SE_Playground
python -B Week_06_Implementation/Assignments/Task_5/rag_coding_agent.py --offline
```

Chunking writes `Task_2/repository_chunks.json`. To regenerate embeddings from the chunk file, use `python -B Week_06_Implementation/Assignments/Task_3/generate_embeddings.py`; this writes embedding storage and may download model weights.

The RAG agent can call the API, replace placeholder method bodies in the target checkout, and write reports/backups under Task_5. `--offline` controls model loading, not API calls. Task_5 reads `OPENAI_API_KEY`, optional `OPENAI_MODEL` and `OPENAI_BASE_URL`, and local `.env` files; environment values take precedence. `--prepare-only` skips generation but still runs repository tests and writes artifacts.

## Testing and validation

Run each command from its specified directory, using an environment with that task's dependencies:

| Working directory | Command |
| --- | --- |
| `Week_06_Implementation/Assignments/Task_3` | `python -B -m unittest -v test_embedding_compatibility` |
| `Week_06_Implementation/Assignments/Task_4` | `python -B -m unittest -v test_match_embeddings` |
| `Week_06_Implementation/Assignments/Task_5` | `python -B -m unittest -v test_rag_coding_agent` |

Task_3 tests require the cached MiniLM model and stored chunks/embeddings. Task_4 tests use the existing embedding storage. Task_5 tests use temporary fixtures and mocked API responses. The original playground tests referenced in historical reports cannot be checked while its checkout is absent.

Use `python -m pip check` to check the selected environment's dependency consistency and `git diff --check` for whitespace errors. Do not present historical reports as current test results.

## Development and AI-assisted changes

- Follow the existing project structure and coding conventions.
- Explain code changes briefly after implementation.
- Always suggest relevant tests for modified code.
- Read the affected assignment's `Task_*.md`, implementation, and relevant reports before changing it. Preserve the existing `Week_08_Dissecting/AGENTS.md` and apply its instructions within that subtree.
- Match the edited file's style: Python generally uses four-space indentation and snake_case functions; preserve local quote/import style rather than reformatting unrelated code.
- Keep changes scoped to the requested assignment. Preserve datasets, prior submissions, reports, and run artifacts unless the task requires updating them.
- Preserve CLI arguments, JSON fields, inclusive source line references, and model/embedding compatibility unless the requested change explicitly requires migration.
- Prefer the existing helpers and task requirements files; do not add dependencies without a concrete need.
- Keep credentials in environment variables or ignored local files. Do not include keys, environments, bytecode, or model caches in commits.
- Inspect Git status before editing and retain unrelated user changes. Do not initialize or replace the playground checkout, regenerate datasets, or run the agent merely to inspect this repository.
- For implementation work, run relevant available tests, describe the result, and identify blocked checks or missing prerequisites. For review-only tasks, follow the local code-review skill's instruction to avoid file changes.
