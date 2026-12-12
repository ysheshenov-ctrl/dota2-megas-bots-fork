@echo off
chcp 65001 >nul
set "DST=d:\SteamLibrary\steamapps\common\dota 2 beta\game\dota\scripts\vscripts\bots"
set "GAMECUST=d:\SteamLibrary\steamapps\common\dota 2 beta\game\dota\scripts\vscripts\game\Customize"

if exist "%DST%" rmdir /s /q "%DST%"
if exist "%GAMECUST%" rmdir /s /q "%GAMECUST%"

if exist "%DST%" (
    echo [ERROR] Could not remove vscripts\bots. Close Dota 2 first and retry!
) else (
    echo [OK] Dota 2 vscripts folder is 100%% VAC-clean!
    echo [INFO] You can now launch Dota 2 and play online matchmaking safely.
)
pause
