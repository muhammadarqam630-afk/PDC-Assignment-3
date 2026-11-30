@echo off
setlocal
set "device=%~1"
if not defined device set "device=multicore"
call "%~dp0run-mpj.bat" 4 %device% ScatterGather
exit /b %errorlevel%