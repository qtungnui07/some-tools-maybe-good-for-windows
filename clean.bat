@echo off
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo pls run as Administrator!
    pause
    exit /b
)

del /f /s /q "%temp%\*" >nul 2>&1
for /d %%i in ("%temp%\*") do rd /s /q "%%i" >nul 2>&1


del /f /s /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%i in ("C:\Windows\Temp\*") do rd /s /q "%%i" >nul 2>&1


del /f /s /q "C:\Windows\Prefetch\*" >nul 2>&1

echo done
pause
exit
