@echo off
cd /d "%~dp0"
py -m venv .venv || goto :err
call .venv\Scripts\activate.bat || goto :err
python -m pip install -r requirements.txt || goto :err
pyinstaller --noconfirm --clean --onefile --windowed --name krytieNiki --add-data "index.html;." app.py || goto :err
echo.
echo OK: dist\krytieNiki.exe
pause
exit /b 0
:err
echo.
echo BUILD FAILED
pause
exit /b 1
