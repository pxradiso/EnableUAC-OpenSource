# ASCII art header
$asciiArt = @"
  _____             _     _      _   _   _    ____ 

 | ____|_ __   __ _| |__ | | ___| | | | / \  / ___|

 |  _| | '_ \ / _` | '_ \| |/ _ \ | | |/ _ \| |    

 | |___| | | | (_| | |_) | |  __/ |_| / ___ \ |___ 

 |_____|_| |_|\__,_|_.__/|_|\___|\___/_/   \_\____|
           
        made by pxradise
 https://github.com/pxradiso
"@
Write-Host $asciiArt -ForegroundColor Cyan

Function Write-Step {
    param (
        [string]$Message
    )
    Write-Host "$Message - Done" -ForegroundColor Green
    Start-Sleep -Seconds 3
}

if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltinRole]::Administrator)) {
    Write-Host "Run as Admin." -ForegroundColor Yellow
    Write-Host "Press any key to close..."
    $null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
    exit
}

$regPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"

Write-Step "Enabling UAC"
Set-ItemProperty -Path $regPath -Name "EnableLUA" -Value 1

Write-Step "Setting prompt behavior to 'Prompt for consent'"
Set-ItemProperty -Path $regPath -Name "ConsentPromptBehaviorAdmin" -Value 2

Write-Step "Enabling prompt on secure desktop"
Set-ItemProperty -Path $regPath -Name "PromptOnSecureDesktop" -Value 1

Write-Step "Enabling Admin Approval Mode for built-in Administrator"
Set-ItemProperty -Path $regPath -Name "FilterAdministratorToken" -Value 1

Write-Host "Configuration completed."

$restart = Read-Host "Do you want to restart your PC now? (Y/N)"

if ($restart -eq "Y" -or $restart -eq "y") {
    Write-Host "Restarting computer..." -ForegroundColor Yellow
    Restart-Computer -Force
} else {
    Write-Host "Restart canceled. Please remember to restart later for changes to take effect." -ForegroundColor Yellow
    Write-Host "Press any key to close..."
    $null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')
}
