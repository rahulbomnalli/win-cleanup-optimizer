@echo off
setlocal EnableExtensions
title System Cleanup & Optimizer

:: Auto-elevate to Administrator (required for Windows\Temp, Prefetch, WU cache, Defrag)
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ==================================================
echo   Windows Cleanup ^& Optimization (Single-Click)
echo ==================================================
echo.

echo [1/8] Cleaning user %%TEMP%% (%TEMP%)...
call :CleanDir "%TEMP%"

echo [2/8] Cleaning Windows Temp (%SystemRoot%\Temp)...
call :CleanDir "%SystemRoot%\Temp"

echo [3/8] Cleaning Crash Dumps ^& Error Reports...
call :CleanDir "%LocalAppData%\CrashDumps"
call :CleanDir "%SystemRoot%\Minidump"
call :CleanDir "%SystemRoot%\LiveKernelReports"
call :CleanDir "%ProgramData%\Microsoft\Windows\WER\ReportArchive"
call :CleanDir "%ProgramData%\Microsoft\Windows\WER\ReportQueue"

echo [4/8] Cleaning Windows Update ^& Delivery Optimization cache...
net stop wuauserv >nul 2>&1
net stop bits >nul 2>&1
call :CleanDir "%SystemRoot%\SoftwareDistribution\Download"
net start bits >nul 2>&1
net start wuauserv >nul 2>&1
powershell -NoProfile -Command "Delete-DeliveryOptimizationCache -Force -ErrorAction SilentlyContinue"

echo [5/8] Emptying Recycle Bin ^& flushing DNS cache...
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue"
ipconfig /flushdns >nul 2>&1

echo [6/8] Cleaning old Windows component backups (WinSxS)...
Dism.exe /Online /Cleanup-Image /StartComponentCleanup

echo [7/8] Running Disk Cleanup on %SystemDrive%...
cleanmgr /d %SystemDrive% /VERYLOWDISK

echo [8/8] Optimizing / Defragmenting drives (TRIM for SSD, Defrag for HDD)...
defrag /C /O

echo.
echo ==================================================
echo   All cleanup ^& optimization tasks completed!
echo ==================================================
pause
exit /b 0

:CleanDir
set "TARGET=%~1"
if not exist "%TARGET%" goto :eof
del /f /s /q "%TARGET%\*" >nul 2>&1
for /d %%D in ("%TARGET%\*") do rd /s /q "%%~fD" >nul 2>&1
goto :eof
