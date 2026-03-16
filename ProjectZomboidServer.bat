@echo off
@setlocal enableextensions
@cd /d "%~dp0"

echo Starting Netbird connection...
echo Please wait while Netbird connects...

REM Start Netbird connection
netbird service install
netbird up

REM Wait for Netbird to establish connection
timeout /t 10 /nobreak >nul

echo Netbird connection established. Starting Project Zomboid Server...

REM Set Java options
SET _JAVA_OPTIONS=
SET PZ_CLASSPATH=./;projectzomboid.jar

echo Starting Project Zomboid Server on port 16261...
echo Server IP will be provided by Netbird

REM Start the server with Netbird IP binding
echo Starting Project Zomboid Server on Netbird IP: 100.87.192.191
".\jre64\bin\java.exe" -XX:+UseZGC -XX:-CreateCoredumpOnCrash -XX:-OmitStackTraceInFastThrow -Xmx3072m -XX:+UseZGC -Djava.library.path=./natives/;./natives/win64/;./ -cp %PZ_CLASSPATH% zombie.network.GameServer -BindAddress 100.87.192.191

echo Server stopped. Disconnecting Netbird...
netbird down

PAUSE
