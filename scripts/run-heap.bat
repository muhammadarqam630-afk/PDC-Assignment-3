@echo off
setlocal
if not defined MPJ_HOME exit /b 1
cd /d "%~dp0..\workspace\PDC_Assignment3\bin" || exit /b 1
call "%MPJ_HOME%\bin\mpjrun.bat" -np 4 -dev multicore -Xms256M -Xmx512M HeapDemo || exit /b 1
call "%MPJ_HOME%\bin\mpjrun.bat" -np 4 -dev multicore -Xms512M -Xmx1024M HeapDemo
exit /b %errorlevel%