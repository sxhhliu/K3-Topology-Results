$ErrorActionPreference = "Stop"
$before = $env:Path
Push-Location -LiteralPath $PSScriptRoot
try {
    $version = (& lean --version | Out-String).Trim()
    if ($LASTEXITCODE -ne 0 -or $version -notmatch 'version 4\.28\.0,') {
        throw "Expected Lean 4.28.0."
    }
    Write-Output $version
    $files = @('SeifertRanks.lean','Barcode.lean','Comparison.lean','Windows.lean','FibreFloors.lean','Sampling.lean','Sharpness.lean','StateSum.lean','Canonical.lean','Fractions.lean','PathSampling.lean','FillingProbes.lean','Compute.lean','Check.lean')
    if (Select-String -LiteralPath $files -Pattern '\b(sorry|sorryAx|admit|axiom|native_decide|unsafe|implemented_by)\b' -CaseSensitive) {
        throw 'Unexpected proof escape or declaration. Inspect the sources.'
    }
    & lake build
    if ($LASTEXITCODE -ne 0) { throw 'Lake build failed.' }
    $checks = @(& lake env lean -DwarningAsError=true Check.lean)
    if ($LASTEXITCODE -ne 0) { $checks; throw 'Boundary cases or axiom check failed.' }
    $checks
    $expected = @(Select-String -LiteralPath 'Check.lean' -Pattern '^#print axioms ' |
        ForEach-Object { $_.Line.Substring(14).Trim() })
    if ($expected.Count -ne 203) { throw "Expected 203 #print axioms queries." }
    foreach ($entry in $expected) {
        $row = @($checks | Where-Object { $_.StartsWith("'$entry' ") })
        if ($row.Count -ne 1) { throw "Missing audit output for $entry" }
        if ($row[0] -eq "'$entry' does not depend on any axioms") { continue }
        if ($row[0] -cnotmatch "depends on axioms: \[([^\]]*)\]$") { throw "Unexpected format for $entry" }
        $names = $Matches[1] -split ', '
        foreach ($item in $names) {
            if ($item -cnotin @('propext','Classical.choice','Quot.sound')) {
                throw "Unexpected dependency $item for $entry"
            }
        }
    }
    $replay = @(& lake env leanchecker -v SeifertRanks Barcode Comparison Windows FibreFloors Sampling Sharpness StateSum Canonical Fractions PathSampling FillingProbes Compute)
    if ($LASTEXITCODE -ne 0) { throw 'Kernel replay failed.' }
    $replay
    foreach ($module in @('SeifertRanks','Barcode','Comparison','Windows','FibreFloors','Sampling','Sharpness','StateSum','Canonical','Fractions','PathSampling','FillingProbes','Compute')) {
        if ("replaying $module" -cnotin $replay) { throw "No kernel replay of $module" }
    }
    Write-Output 'PASS: 13 modules replayed, 203 axiom reports checked, boundary tests passed.'
} finally {
    Pop-Location
    $env:Path = $before
}
