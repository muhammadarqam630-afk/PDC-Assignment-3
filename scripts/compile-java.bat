@echo off
setlocal
if not defined MPJ_HOME exit /b 1
cd /d "%~dp0..\workspace\PDC_Assignment3" || exit /b 1
if not exist bin mkdir bin
javac -g -cp "%MPJ_HOME%\lib\mpj.jar" -d bin src\HelloMPJ.java src\HeapDemo.java src\ArgumentDemo.java src\PingPong.java src\ScatterGather.java
exit /b %errorlevel%