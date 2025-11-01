# PowerShell helper to run the dev server from the project root
# Run using: powershell -ExecutionPolicy Bypass -File .\start_server.ps1
Set-Location -Path $PSScriptRoot
Write-Host "=== Installing requirements (may prompt) ==="
py -3 -m pip install -r requirements.txt
Write-Host "=== Applying migrations ==="
py -3 manage.py migrate
Write-Host "=== Starting Django development server on 127.0.0.1:8000 ==="
py -3 manage.py runserver 127.0.0.1:8000
