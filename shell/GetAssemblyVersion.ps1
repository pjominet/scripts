# Path to the appsettings.json file at the root of the project
$appSettingsFile = Join-Path -Path (Get-Location) -ChildPath "appsettings.json"

# Check if the appsettings.json file exists
if (-Not (Test-Path -Path $appSettingsFile)) {
    Write-Error "appsettings.json file not found at $appSettingsFile"
    Exit 1
}

# Read the appsettings.json file and parse the JSON
try {
    $json = Get-Content $appSettingsFile | ConvertFrom-Json
} catch {
    Write-Error "Failed to read or parse appsettings.json"
    Exit 1
}

# Extract the version components from the JSON
$major = $json.Version.Major
$minor = $json.Version.Minor
$patch = $json.Version.Patch
$rev = $json.Version.BuildNumber

# If revision is null or empty, default it to "0"
if (-not $rev) {
    $rev = "0"
}

# Construct the version string (Major.Minor.Patch.Rev)
$versionString = "$major.$minor.$patch.$rev"

# Output to pipeline variable
Write-Host "Assembly version: $versionString"
Write-Host "##vso[task.setvariable variable=FileVersion;isoutput=true;isreadonly=true;]$versionstring"

Write-Host Get-ChildItem -Path $(Build.SourcesDirectory)