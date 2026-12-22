@echo off
cd /d "%~dp0"
for /f "tokens=5" %%a in ('netstat -aon ^| findstr :8089') do taskkill /f /pid %%a >nul 2>&1
echo Starting server on http://localhost:8089 ...
start "" "http://localhost:8089/index.html"
python -m http.server 8089
