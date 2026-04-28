# install.ps1
# Bootstrap script to set up PowerShell profile from GitHub

$profileDir = Split-Path $PROFILE
$repoUrl = "https://github.com/JSPhail/psprofile.git"

Write-Host "Installing PowerShell profile from $repoUrl..."

# Clone the repository
git clone $repoUrl $profileDir

# Source the profile
. $PROFILE

Write-Host "PowerShell profile installed and loaded!" -ForegroundColor Green