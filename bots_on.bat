@echo off
chcp 65001 >nul
set "SRC=%~dp0"
set "DST=d:\SteamLibrary\steamapps\common\dota 2 beta\game\dota\scripts\vscripts\bots"
set "GAMECUST=d:\SteamLibrary\steamapps\common\dota 2 beta\game\dota\scripts\vscripts\game\Customize"

if exist "%GAMECUST%" rmdir /s /q "%GAMECUST%"
if not exist "%DST%" mkdir "%DST%"

robocopy "%SRC:~0,-1%" "%DST%" /MIR /XD ".git" /XF "*.bat" "*.ps1" "*.md" ".gitignore" /NFL /NDL /NJH /NJS /NP
if %ERRORLEVEL% LEQ 7 (
    echo [OK] OHA Megas Fork deployed to vscripts\bots (clean, without .git or game\Customize).
    echo [INFO] Choose "Local Dev Script" in Dota 2 Bot Match.
    echo [INFO] Run vac_clean.bat BEFORE queuing online with humans!
) else (
    echo [ERROR] Robocopy failed with code %ERRORLEVEL%. Close Dota 2 and try again.
)
pause
