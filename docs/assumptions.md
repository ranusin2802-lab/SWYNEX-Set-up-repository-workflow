# Input Data Dictionary & Assumptions

## 1. Field Definitions & Units

| Field | Example | Meaning / Unit | Documented Constraint |
| :--- | :--- | :--- | :--- |
| `run_id` | `RUN-0001` | Synthetic identifier; preserve as text | Required, must stay text (e.g., `RUN-XXXX`), non-empty, and unique. |
| `stage` | `processing` | Stage; fictional practice value | Required, non-empty text value. |
| `status` | `pending` | Status; fictional practice value | Required, non-empty text value. |
| `duration_seconds` | `41` | Duration seconds; fictional practice value | Required, numeric value in **seconds**, must be `>= 0`. |
| `version` | `Version 1` | Version; fictional practice value | Required, non-empty text value. |

## 2. Missing Value & Data Handling Rules
* **No Silent Replacement:** Blank or missing fields will **not** be auto-filled with `0`, `"unknown"`, or default text. Any empty cell is explicitly flagged as `MISSING_VALUE`.
* **Preserve Text Formatting:** `run_id` is always treated as text so leading zeros (`0001`) are never lost.
* **Constraint Enforcement:** Any row breaking a rule (such as negative `duration_seconds` or an invalid `run_id`) is flagged as `CONSTRAINT_VIOLATION`.
* **Source Protection:** `input/practice-data.csv` remains untouched; all tests run against `work/practice-data-working.csv`.
