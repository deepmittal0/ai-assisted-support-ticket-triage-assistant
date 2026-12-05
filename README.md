# AI-Assisted Support Ticket Triage Assistant

![Python 3.12](https://img.shields.io/badge/Python-3.12-177e89?style=flat) ![SQL SQLite](https://img.shields.io/badge/SQL-SQLite-177e89?style=flat) ![Docker demo](https://img.shields.io/badge/Docker-demo-177e89?style=flat) [![Portfolio checks](https://github.com/deepmittal0/ai-assisted-support-ticket-triage-assistant/actions/workflows/portfolio.yml/badge.svg)](https://github.com/deepmittal0/ai-assisted-support-ticket-triage-assistant/actions/workflows/portfolio.yml)

A support triage example that ranks tickets by who is blocked and how widely an incident affects the team.

## Business impact

Measured on the bundled synthetic fixture. These figures describe the example workload.

| Metric | Sample result |
|---|---:|
| True positives | 2 |
| Urgent precision | 1.0 |
| Urgent recall | 0.67 |

T5 is urgent in the label set but the rule misses it. Review single-user critical incidents before routing.

## Architecture

```mermaid
flowchart TD
    A["Ticket observations · CSV"] --> B["Typed SQLite table"]
    B --> C["Ticket Triage rules"]
    C --> D["Decision rows"]
    C --> E["Three aggregate KPIs"]
    D --> F["Report view"]
    E --> F
```

## Features

- Inspect [input definitions](docs/data-dictionary.md) and change the [synthetic data](data/observations.csv).
- Trace a decision through the [query](sql/report.sql) and [metric formulas](docs/interpretation.md).
- Export report rows as CSV for downstream analysis.
- [docs/confusion-matrix.csv](docs/confusion-matrix.csv)
- [docs/openapi.json](docs/openapi.json)
- [docs/run-service.md](docs/run-service.md)
- [prompts/triage.md](prompts/triage.md)

## Tech stack

Python 3.12 · SQLite 3.37+ (STRICT tables) · HTTP API · Docker. The main report uses the Python standard library.

## Screenshots and demo

![Measured sample results for AI-Assisted Support Ticket Triage Assistant](assets/report-view.png)

[Open the HTML dashboard source](docs/dashboard.html) · [Original illustrated walkthrough](https://github.com/deepmittal0/ai-assisted-support-ticket-triage-assistant/blob/project-improvements/example/walkthrough.mp4)


## Quick start

From the repository root, with Python 3.12 installed:

```sh
python report.py
python report.py --input data/observations.csv --csv
```

Open `docs/dashboard.html` in a browser for the bundled sample view. The live CLI recalculates every time it runs.

## Sample output

First decision row. [Full output](docs/sample-output.json).

```json
{
  "ticket": "T1",
  "expected": "urgent",
  "predicted": "urgent"
}
```

## Folder tree

```text
.github/
.gitignore
.pre-commit-config.yaml
Dockerfile
assets/
data/
docs/
example/
portfolio-metadata.json
prompts/
report.py
requirements-dev.txt
server.py
sql/
tests/
```

## Tests

```sh
python -m pip install -r requirements-dev.txt
python -m pytest --cov=report --cov-fail-under=60
```

The coverage gate applies to the reporting module. The reference fixture, CSV export, JSON output, malformed header and empty input are tested.
- `python server.py --help`

## Roadmap

Validate the decision rule on a larger authorised sample, record failure cases, and measure the effect on the decision described above.

## Author and contact

Deep Mittal · Bengaluru · [GitHub](https://github.com/deepmittal0) · [LinkedIn](https://www.linkedin.com/in/deepmittal0/) · [Email](mailto:itsdeepmittal@gmail.com)
