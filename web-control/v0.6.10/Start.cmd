@echo off
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (python bridge.py) else (py -3 bridge.py)
if errorlevel 1 pause
exit /b
