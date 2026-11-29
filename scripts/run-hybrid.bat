@echo off
setlocal

if not defined MPJ_HOME (
    echo ERROR: MPJ_HOME is not configured.
    exit /b 1
)

cd /d "%~dp0..\workspace\PDC_Assignment3"

if not exist bin mkdir bin

javac -g -cp "%MPJ_HOME%\lib\mpj.jar" -d bin src\HelloMPJ.java

if errorlevel 1 exit /b 1

copy /Y "%~dp0..\cluster\machines" bin\machines >nul

if errorlevel 1 exit /b 1

cd bin

call "%MPJ_HOME%\bin\mpjrun.bat" -np 4 -dev hybdev HelloMPJ

exit /b %errorlevel%