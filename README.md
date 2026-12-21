# Simulated Delivery Pipeline Workflow

## 1. Repository Workflow Diagram
```mermaid
flowchart LR
    A[input/practice-data.csv<br/>Untouched Original] --> B[work/practice-data-working.csv<br/>Isolated Working Copy]
    B --> C[feature/pipeline-validation<br/>Assumptions & Validation Script]
    C --> D{3 Validation Tests<br/>Normal / Missing / Constraint}
    D -- Fail --> C
    D -- Pass --> E[develop<br/>Integration Branch]
    E --> F[Protected main<br/>Approved Release Path]
```

## 2. Short Explanation of Changes & Decisions
* **Original Data Protection:** Kept `input/practice-data.csv` and `input/data-dictionary.csv` completely untouched on `main`; created `work/practice-data-working.csv` for all validation checks.
* **Branch & Release Workflow:** Isolated documentation (`docs/assumptions.md`) and validation logic (`work/validate.ps1`) on `feature/pipeline-validation`, integrated through `develop`, and merged into `main` as the protected release path.
* **Data Integrity Rules:** Preserved `run_id` as text (`RUN-0001` through `RUN-0024`), enforced numeric non-negative values for `duration_seconds`, and flagged blank fields explicitly (`MISSING_VALUE`) rather than silently replacing missing data.
* **Test Verification:** Executed Normal (`T01`), Missing-Input (`T02`), and Constraint-Violation (`T03`) cases and recorded Expected vs. Observed results in `validation-template.csv`.
* **Mock Inputs Included:** Stored supplied mock input files in `input/` as read-only reference fixtures and verified validation behavior against them.
