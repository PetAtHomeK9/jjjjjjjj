@echo off
REM Run from project root by double-clicking or running in cmd.exe
cd /d "%~dp0"

echo === Installing requirements (may ask for elevation) ===
py -3 -m pip install -r requirements.txt
if %ERRORLEVEL% neq 0 echo pip install returned error code %ERRORLEVEL%

echo.
echo === Applying database migrations ===
py -3 manage.py migrate
if %ERRORLEVEL% neq 0 echo manage.py migrate returned error code %ERRORLEVEL%

echo.
echo === Starting Django development server on 127.0.0.1:8000 ===
py -3 manage.py runserver 127.0.0.1:8000

echo.
pause
