# Delivery Pipeline Practice Project

## 1. Workflow Diagram
```mermaid
flowchart LR
    Raw[Raw Practice Inputs] --> Copy[Isolated Working Copy]
    Copy --> Feature[Feature Branch Validation]
    Feature --> Check{Three Test Cases}
    Check -- Fails --> Feature
    Check -- Passes --> Dev[Integration Branch]
    Dev --> Main[Protected Main Branch]
```

## 2. Tools & Setup Steps
* **Tools Used:** Git, GitHub, PowerShell, and VS Code.
* **How to Reproduce:**
  1. Clone the repository to your local machine and open the folder in VS Code.
  2. Run the PowerShell validation script inside the `work` folder to check the records and test cases.
  3. Open `validation-template.csv` to inspect expected versus observed results.

## 3. Assumptions & Data Handling Decisions
* **Synthetic Data Only:** All files contain fictional practice data with no credentials or real personal information.
* **Untouched Source Files:** Original practice and mock input files stay read-only inside `input/`; all processing happens on separate copies in `work/`.
* **Text Preservation & Units:** Identifiers (`run_id`) remain formatted as text (`RUN-XXXX`), and durations (`duration_seconds`) are validated as non-negative numbers in seconds.
* **No Silent Replacement:** Blank cells are explicitly flagged as missing rather than quietly filled with default values.
* **Protected Release Path:** Changes are built on a feature branch, combined on `develop`, and merged into `main` via pull request.

## 4. Limitations
* **Local Execution:** Validation runs manually in a local PowerShell terminal rather than an automated cloud CI pipeline.
* **Basic Schema Rules:** Checks verify required fields, identifier prefixes, and numeric durations, without cross-file lookups.

