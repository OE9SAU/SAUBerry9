@echo off
setlocal
cd /d "%~dp0"
where py.exe >nul 2>nul
if errorlevel 1 goto python
py -3 gui.py
if errorlevel 1 pause
exit /b
:python
python gui.py
if errorlevel 1 pause
