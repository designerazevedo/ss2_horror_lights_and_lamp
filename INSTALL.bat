@echo off
rem Installs the mod (asks for administrator rights: the game is usually in Program Files)
net session >nul 2>&1 || (powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs" & exit /b)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0installer\install.ps1" install
