@echo off
rem Opens Event Control in its own Chrome/Edge window with graphics acceleration on.
rem The "data" folder next to this file keeps the list, so copying the whole folder moves everything.
setlocal
set "B="
for %%P in ("%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LocalAppData%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe") do if not defined B if exist "%%~P" set "B=%%~P"
if not defined B (
  echo Google Chrome or Microsoft Edge was not found. Please install Chrome.
  pause
  exit /b 1
)
set "U=%~dp0index.html"
set "U=%U:\=/%"
start "" "%B%" --user-data-dir="%~dp0data" --app="file:///%U%" --start-maximized --no-first-run --no-default-browser-check --disable-extensions --autoplay-policy=no-user-gesture-required --ignore-gpu-blocklist %*
