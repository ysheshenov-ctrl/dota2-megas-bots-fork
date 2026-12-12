param(
    [Parameter(Mandatory = $true)]
    [string]$Message
)

$ErrorActionPreference = "Stop"
$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$verFile = Join-Path $repoRoot "FuncLib\systems\version.lua"
$changelogFile = Join-Path $repoRoot "CHANGELOG.md"

$content = [System.IO.File]::ReadAllText($verFile, [System.Text.Encoding]::UTF8)
$m = [regex]::Match($content, 'forkVersion="(\d+)\.(\d+)\.(\d+)"')
if (-not $m.Success) {
    throw "Could not parse forkVersion in $verFile"
}

$major = [int]$m.Groups[1].Value
$minor = [int]$m.Groups[2].Value
$patch = [int]$m.Groups[3].Value + 1
$newVer = "$major.$minor.$patch"
$tag = "v$newVer"
$today = Get-Date -Format "yyyy-MM-dd"

$newContent = $content -replace 'forkVersion="[^"]+"', "forkVersion=`"$newVer`""
$newContent = $newContent -replace 'Megas Fork v\d+\.\d+\.\d+', "Megas Fork v$newVer"
[System.IO.File]::WriteAllText($verFile, $newContent, (New-Object System.Text.UTF8Encoding($false)))

$cl = [System.IO.File]::ReadAllText($changelogFile, [System.Text.Encoding]::UTF8)
$nl = if ($cl.Contains("`r`n")) { "`r`n" } else { "`n" }
$entry = "## [$tag] - $today$nl$nl- $Message$nl$nl"
$marker = "---$nl$nl## ["
if ($cl.Contains($marker)) {
    $cl = $cl.Replace($marker, "---$nl$nl" + $entry + "## [")
} else {
    $cl = $cl + $nl + $entry
}
[System.IO.File]::WriteAllText($changelogFile, $cl, (New-Object System.Text.UTF8Encoding($false)))

# Note: Never copy to vscripts\game\Customize (triggers VAC file integrity check in online matchmaking).
# Use bots_on.bat to deploy clean scripts for Local Dev Bot matches and vac_clean.bat before online play.

Push-Location $repoRoot
try {
    git add -A
    git commit -m "$tag - $Message"
    git tag -a $tag -m "$tag - $Message"
    Write-Output "Released $tag ($Message)"
} finally {
    Pop-Location
}
