from validate import validate_row


def test_t01_normal_input():
    row = {
        "run_id": "RUN-0001",
        "stage": "build",
        "status": "pending",
        "duration_seconds": "41",
        "version": "Version 1",
    }
    assert validate_row(row) == []


def test_t02_missing_input():
    row = {
        "run_id": "RUN-0002",
        "stage": "test",
        "status": "",
        "duration_seconds": "25",
        "version": "Version 1",
    }
    errors = validate_row(row)
    assert "status: MISSING_VALUE" in errors


def test_t03_constraint_violation():
    row = {
        "run_id": "RUN-0003",
        "stage": "deploy",
        "status": "success",
        "duration_seconds": "-10",
        "version": "Version 1",
    }
    errors = validate_row(row)
    assert "duration_seconds: CONSTRAINT_VIOLATION (< 0)" in errors
