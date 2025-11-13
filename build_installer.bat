@echo off
setlocal

if not exist venv (
    python -m venv venv
)

call venv\Scripts\activate.bat
pip install --upgrade pip
pip install -r requirements.txt
pip install pyinstaller

pyinstaller --noconfirm --onefile --icon assets/icon.ico --add-data "src\\templates;templates" --add-data "src\\static;static" --add-data "assets\\icon.ico;assets" src\\desktop_app.py

if exist dist\ControleEstoque.exe del /f /q dist\ControleEstoque.exe
rename dist\desktop_app.exe ControleEstoque.exe

echo Instalador gerado em dist\ControleEstoque.exe
