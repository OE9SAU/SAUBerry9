@echo off
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (python Spektrum-Test.py) else (py -3 Spektrum-Test.py)
pause
