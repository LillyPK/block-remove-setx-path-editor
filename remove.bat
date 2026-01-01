@echo off

echo if this didnt work run it as admin

takeown /f C:\Windows\System32\setx.exe
icacls C:\Windows\System32\setx.exe /grant %username%:F
ren C:\Windows\System32\setx.exe setx.exe.blocked

takeown /f C:\Windows\SysWOW64\setx.exe
icacls C:\Windows\SysWOW64\setx.exe /grant %username%:F
ren C:\Windows\SysWOW64\setx.exe setx.exe.blocked
pause
