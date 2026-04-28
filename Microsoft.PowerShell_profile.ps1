
Set-Alias python "C:\Python312\python.exe"
Set-Alias pip "C:\Python312\Scripts\pip.exe"

Set-Alias python38 "C:\Python38\python.exe"
Set-Alias pip38 "C:\Python38\Scripts\pip.exe"


Set-Alias filecannon "C:\tools\filecannon\start.ps1"
Set-Alias scripts "C:\tools\scripts\lsscripts.ps1"
Set-Alias ez "C:\tools\scripts\extract-Zip.ps1"
Set-Alias repos "C:\tools\scripts\repos.ps1"

$desktop = (New-Object -ComObject Shell.Application).Namespace('shell:Desktop').Self.Path
$downloads = (New-Object -ComObject Shell.Application).Namespace('shell:Downloads').Self.Path

Set-PSReadLineOption -PredictionViewStyle ListView


$env:GOOGLE_CLOUD = "test123"

function prompt {
    $user = [System.Environment]::UserName
    $hostName = $env:COMPUTERNAME
    $cwd = Get-Location

    Write-Host "[$user@$hostName]" -ForegroundColor Cyan -NoNewline
    Write-Host " $cwd" -ForegroundColor Green -NoNewline
    return "`nPS > "
}


#Make a dir and cd to it
function mkcd {
    param([string]$name)
    if (-not $name) {
        Write-Host "Usage: mkcd <foldername>"
        return
    }
    New-Item -ItemType Directory -Path $name -Force | Out-Null
    Set-Location $name
}

#Copy current pwd
function cppath {
    $pwd.Path | Set-Clipboard
    Write-Host "Copied path: $($pwd.Path)"
}



# Import the Chocolatey Profile that contains the necessary code to enable
# tab-completions to function for `choco`.
# Be aware that if you are missing these lines from your profile, tab completion
# for `choco` will not function.
# See https://ch0.co/tab-completion for details.
$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
if (Test-Path($ChocolateyProfile)) {
  Import-Module "$ChocolateyProfile"
}