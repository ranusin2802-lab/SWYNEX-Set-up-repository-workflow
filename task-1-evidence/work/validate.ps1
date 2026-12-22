$RequiredFields = @("run_id", "stage", "status", "duration_seconds", "version")

function Test-PipelineRow {
    param ($Row)
    $Errors = @()

    # 1. Check for missing/empty values (DO NOT silently replace them)
    foreach ($Field in $RequiredFields) {
        $Val = $Row.$Field
        if ($null -eq $Val -or $Val.ToString().Trim() -eq "") {
            $Errors += "MISSING_VALUE in '$Field'"
        }
    }

    if ($Errors.Count -gt 0) {
        return @{ IsValid = $false; Message = ($Errors -join "; ") }
    }

    # 2. Constraint check: run_id must start with 'RUN-'
    $RunId = $Row.run_id.ToString().Trim()
    if (-not $RunId.StartsWith("RUN-")) {
        $Errors += "CONSTRAINT_VIOLATION: run_id '$RunId' must start with 'RUN-'"
    }

    # 3. Constraint check: duration_seconds must be a non-negative number
    $Duration = 0.0
    if (-not [double]::TryParse($Row.duration_seconds, [ref]$Duration)) {
        $Errors += "CONSTRAINT_VIOLATION: duration_seconds '$($Row.duration_seconds)' is not numeric"
    }
    elseif ($Duration -lt 0) {
        $Errors += "CONSTRAINT_VIOLATION: duration_seconds ($Duration) cannot be negative"
    }

    if ($Errors.Count -gt 0) {
        return @{ IsValid = $false; Message = ($Errors -join "; ") }
    }

    return @{ IsValid = $true; Message = "VALID" }
}

# Part A: Check all 24 rows in your working copy
$Rows = Import-Csv -Path "work/practice-data-working.csv"
Write-Host "`n--- Checking $($Rows.Count) Working Records ---" -ForegroundColor Cyan
$Index = 1
foreach ($Row in $Rows) {
    $Result = Test-PipelineRow -Row $Row
    $Tag = if ($Result.IsValid) { "PASS" } else { "FAIL" }
    Write-Host ("Row {0:D2} ({1}): [{2}] {3}" -f $Index, $Row.run_id, $Tag, $Result.Message)
    $Index++
}

# Part B: Run the 3 required test cases
Write-Host "`n--- Running 3 Required Test Cases ---" -ForegroundColor Cyan
$TestCases = @(
    @{ Name = "Normal Case"; Data = [PSCustomObject]@{ run_id = "RUN-0001"; stage = "processing"; status = "pending"; duration_seconds = "41"; version = "Version 1" } },
    @{ Name = "Empty/Missing Case"; Data = [PSCustomObject]@{ run_id = "RUN-0002"; stage = "processing"; status = ""; duration_seconds = "25"; version = "Version 1" } },
    @{ Name = "Constraint Violation Case"; Data = [PSCustomObject]@{ run_id = "RUN-0003"; stage = "processing"; status = "failed"; duration_seconds = "-10"; version = "Version 1" } }
)

foreach ($Test in $TestCases) {
    $Result = Test-PipelineRow -Row $Test.Data
    $Tag = if ($Result.IsValid) { "PASS" } else { "FAIL" }
    Write-Host "$($Test.Name): [$Tag] -> $($Result.Message)"
}
