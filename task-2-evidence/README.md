# SWYNEX Delivery Pipeline CI Workflow

## 1. Workflow Diagram
```mermaid
flowchart LR
    Raw[Raw Inputs: input/] --> Copy[Working Copy: work/]
    Copy --> Branch[Feature Branch]
    Branch --> CI{GitHub Actions CI}
    CI -- Lint / Tests Fail --> Branch
    CI -- Lint & Tests Pass --> PR[Pull Request]
    PR --> Main[Protected Main Branch]
```

## 2. Tools & Setup Steps
- **Tools Used:** Git, GitHub, GitHub Actions, Python (`flake8`, `pytest`), PowerShell, and VS Code.
- **How to Reproduce:**
  1. Clone the repository and open it in VS Code.
  2. Run `flake8 work/ --max-line-length=100` to execute the lint gate.
  3. Run `pytest work/ -v` to execute the automated test suite.
  4. Review `validation-template.csv` for expected vs. observed results.

## 3. Data Handling & Guardrails
- **Synthetic Inputs Only:** Contains only fictional practice records with zero credentials or personal data.
- **Read-Only Originals:** `input/practice-data.csv` (24 records, 5 fields) and `input/data-dictionary.csv` stay untouched; processing runs on `work/practice-data-working.csv`.
- **Units & Missing Values:** `duration_seconds` is enforced as non-negative seconds (`>= 0`), and blank fields are explicitly flagged (`MISSING_VALUE`) without silent replacement.


