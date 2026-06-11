@echo off
title Fun Demo Script

echo Starting safe demo...

:: Open a few harmless apps
start calc
start notepad
start mspaint

:: Create a red text RTF file (opens in WordPad)
powershell -Command ^
"$rtf = '{\rtf1\ansi\deff0 {\colortbl;\red255\green0\blue0;} \cf1 I SEE YOU\par I SEE YOU\par I SEE YOU\par}'; ^
Set-Content -Path \"$env:temp\seen.rtf\" -Value $rtf; ^
Start-Process \"$env:temp\seen.rtf\""

:: Simple safe color flashing in CMD (NOT system-wide)
for /l %%i in (1,1,10) do (
    color 0c
    timeout /t 1 >nul
    color 0a
    timeout /t 1 >nul
)

color 07
echo Done!
pause