@echo off
setlocal
cd /d "%~dp0"
where py.exe >nul 2>nul
if errorlevel 1 goto python
py -3 -m PyInstaller --onefile --windowed --clean --noconfirm --icon="icon.ico" --add-data "icon.png;." --name "SAUBerry9_Interface_v1.0.1" gui.py
exit /b %errorlevel%
:python
python -m PyInstaller --onefile --windowed --clean --noconfirm --icon="icon.ico" --add-data "icon.png;." --name "SAUBerry9_Interface_v1.0.1" gui.py
exit /b %errorlevel%
