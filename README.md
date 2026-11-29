# AI-Native Data Platforms: supplementary artefacts

Supplementary material for the article

> K. Sandra, A. Ramesh Kumar, T. Gankidi, K. Bhusanurmath, and P. Maganur,
> "Engineering AI-Native Data Platforms: A Reference Architecture and Control-Gated
> Maturity Model for Agentic Pipelines, Observability, and Governance," submitted to
> *IEEE Access*, 2026.

The repository contains every checkable artefact described in the paper: the three
agent-aware OpenLineage facets, the events of the evaluation scenario, the autonomy-gate
policy and its tests, the forensic queries, and a script that executes them.

## Contents

| Path | Contents |
|---|---|
| `schemas/` | JSON Schemas (Draft 2020-12) for `ainp_agentAction`, `ainp_agentChange`, and `ainp_agentProvenance`, in the OpenLineage custom-facet layout. Also a local stub of the OpenLineage 2-0-2 base facet definitions for offline validation |
| `events/` | OpenLineage events for every scenario case in Section VIII (c1 to c8b), and one later run of the data job |
| `probes/` | A deliberately non-compliant event used to show that query Q3 detects violations |
| `policy/` | The Rego policy of Listing 4 (`agentgate.rego`), its 39 tests, and the registry and catalogue data used by the tests |
| `queries/` | Forensic queries Q1 to Q4 (SQLite JSON functions) |
| `figures/` | Fig. 1 (vector PDF and PNG) and the script that draws it |
| `literature_search/` | Documented re-run of the database search (29 Nov 2026): scripts, search log, all fetched and deduplicated records, screening protocol, every screening decision, selection flow (`flow.md`), and the match against the paper's references |
| `prov_o_mapping.md` | Full W3C PROV-O reading of the facets |
| `make_fixtures.py` | Generates the events, policy tests, and policy data from one set of case definitions |
| `run_checks.py` | Validates the events against the schemas, checks policy-input names, runs Q1 to Q4, and writes `results.md` |
| `results.md` | Output of the last run of `run_checks.py` |

## Reproduce

Requirements: Python 3.10 or later with the `jsonschema` package, and
[Open Policy Agent](https://www.openpolicyagent.org/) 1.x.

```
python make_fixtures.py     # regenerate events, policy tests, and policy data
python run_checks.py        # schema validation, name check, queries Q1-Q4 -> results.md
opa check --strict policy   # policy syntax check
opa test policy -v          # 39 policy tests

# literature search (needs internet access to api.openalex.org)
cd literature_search
python run_search.py        # re-runs the search; counts change as OpenAlex grows
python dedup_and_match.py
python finalize.py          # needs the screening decision files
```

Results reported in the paper (OPA 1.23.0, SQLite 3.53.4, run 29 November 2026):

- all 21 facet instances are valid;
- Q1 to Q4 return their expected rows, and Q3 detects the planted violation;
- 39/39 policy tests pass;
- three deliberately broken copies of the policy each fail at least one test;
- `opa bench` measured a mean of 0.15 ms per decision.

## Licence

- Code (`*.py`, `*.rego`, `*.sql`, and the JSON schemas and data): MIT licence, see `LICENSE`.
- Documentation and figures (`*.md`, `figures/*.pdf`, `figures/*.png`): Creative Commons Attribution 4.0, see `LICENSE-DOCS.md`.

## How to cite

Cite the article above. To cite this software archive, use the DOI on its Zenodo
record, or see `CITATION.cff`.
