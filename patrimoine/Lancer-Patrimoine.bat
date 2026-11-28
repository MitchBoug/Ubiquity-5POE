@echo off
chcp 65001 >nul
title Patrimoine
setlocal
set "URL=file:///%~dp0index.html"
set "URL=%URL:\=/%"

set "EDGE=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not exist "%EDGE%" set "EDGE=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if exist "%EDGE%" (
  start "" "%EDGE%" --app="%URL%" --window-size=1280,860
  goto :fin
)

set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LocalAppData%\Google\Chrome\Application\chrome.exe"
if exist "%CHROME%" (
  start "" "%CHROME%" --app="%URL%" --window-size=1280,860
  goto :fin
)

echo Navigateur Edge ou Chrome introuvable.
echo Ouvrez simplement le fichier index.html avec un double-clic.
pause

:fin
endlocal
