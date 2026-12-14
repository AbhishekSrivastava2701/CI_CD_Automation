
# Automatically commit and push index.html

$ErrorActionPreference = "Stop"

# Navigate to repository root
Set-Location (Split-Path $PSScriptRoot -Parent)

# Stage portfolio file
git add -- index.html

# Check whether index.html has changes
git diff --cached --quiet -- index.html

if ($LASTEXITCODE -eq 0) {
    exit 0
}

# Commit changes
git commit -m "Auto update portfolio"

if ($LASTEXITCODE -ne 0) {
    throw "Git commit failed"
}

# Push to GitHub
$branch = git branch --show-current

git push origin $branch

if ($LASTEXITCODE -ne 0) {
    throw "Git push failed"
}

Write-Host "Portfolio successfully pushed to GitHub!"
