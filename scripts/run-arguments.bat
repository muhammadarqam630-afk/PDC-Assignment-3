@echo off
call "%~dp0run-mpj.bat" 4 multicore ArgumentDemo 100 5 || exit /b 1
call "%~dp0run-mpj.bat" 4 multicore ArgumentDemo 20 3 || exit /b 1
call "%~dp0run-mpj.bat" 4 multicore ArgumentDemo
exit /b %errorlevel%