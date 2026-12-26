@echo off
setlocal
cd /d "%~dp0"
where py.exe >nul 2>nul
if errorlevel 1 goto python
py -3 main.py %*
exit /b %errorlevel%
:python
python main.py %*
exit /b %errorlevel%
