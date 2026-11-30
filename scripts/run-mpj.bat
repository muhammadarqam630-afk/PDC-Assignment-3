@echo off
setlocal
if not defined MPJ_HOME exit /b 1
if "%~3"=="" (
 echo Usage: run-mpj.bat count device class [arguments]
 exit /b 1
)
cd /d "%~dp0..\workspace\PDC_Assignment3\bin" || exit /b 1
if /i "%~2"=="niodev" copy /Y "%~dp0..\cluster\machines" machines >nul
if /i "%~2"=="hybdev" copy /Y "%~dp0..\cluster\machines" machines >nul
call "%MPJ_HOME%\bin\mpjrun.bat" -np %1 -dev %2 %3 %4 %5 %6 %7 %8 %9
exit /b %errorlevel%