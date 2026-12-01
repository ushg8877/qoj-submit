@echo off
setlocal
if exist "%~dp0.venv\Scripts\python.exe" (
    set "QOJ_SUBMIT_VENV=%~dp0.venv"
    "%~dp0.venv\Scripts\python.exe" -X utf8 "%~dp0submit" %*
) else (
    py -3 -X utf8 "%~dp0submit" %*
)
exit /b %ERRORLEVEL%
