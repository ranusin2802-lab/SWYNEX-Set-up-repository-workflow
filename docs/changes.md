# Change Log: Build CI Tests

- **Baseline Preserved:** Extended `SWYNEX-Set-up-repository-workflow` on branch `feature/ci-tests`, keeping `input/practice-data.csv` (24 records, 5 fields) read-only.
- **CI Gates Implemented:** Added `.github/workflows/ci.yml` with a `flake8` Lint Gate and a `pytest` Test Gate triggered on pushes and pull requests.
- **Validation & Test Coverage:** Added `work/validate.py` and `work/test_validate.py` to enforce required fields (`run_id`, `stage`, `status`, `duration_seconds`, `version`), preserve units (`duration_seconds` in seconds >= 0), flag blank cells without silent replacement, and verify normal, missing-input, and constraint-violation cases.
