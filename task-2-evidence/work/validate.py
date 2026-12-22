import csv

ALLOWED_STAGES = {"build", "test", "deploy"}
ALLOWED_STATUSES = {"success", "failed", "pending"}
REQUIRED_FIELDS = ["run_id", "stage", "status", "duration_seconds", "version"]


def validate_row(row: dict) -> list[str]:
    errors = []

    # Check for missing or empty values without silent replacement
    for field in REQUIRED_FIELDS:
        val = row.get(field)
        if val is None or str(val).strip() == "":
            errors.append(f"{field}: MISSING_VALUE")

    if errors:
        return errors

    # Validate allowed values for stage and status
    if row["stage"].strip() not in ALLOWED_STAGES:
        errors.append(f"stage: INVALID_VALUE ({row['stage']})")

    if row["status"].strip() not in ALLOWED_STATUSES:
        errors.append(f"status: INVALID_VALUE ({row['status']})")

    # Validate duration_seconds (unit: seconds, must be >= 0)
    try:
        duration = float(row["duration_seconds"])
        if duration < 0:
            errors.append("duration_seconds: CONSTRAINT_VIOLATION (< 0)")
    except ValueError:
        errors.append("duration_seconds: INVALID_TYPE")

    return errors


def validate_csv(filepath: str) -> dict[str, list[str]]:
    issues = {}
    with open(filepath, mode="r", encoding="utf-8", newline="") as f:
        reader = csv.DictReader(f)
        for idx, row in enumerate(reader, start=2):
            row_errors = validate_row(row)
            if row_errors:
                row_id = row.get("run_id") or f"Row-{idx}"
                issues[row_id] = row_errors
    return issues
