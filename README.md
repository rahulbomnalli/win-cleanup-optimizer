# Windows Single-Click Cleanup & Optimizer

A lightweight, single-click Windows batch script that cleans temporary files, caches, crash dumps, and optimizes drives.

## What It Does

1. **Auto-Elevates to Administrator** (required for system directories, WinSxS cleanup, and drive optimization).
2. **User & Windows Temp:** Cleans `%TEMP%` and `%SystemRoot%\Temp` (skips locked in-use files). Leaves `Prefetch` intact.
3. **Crash Dumps & Error Reports:** Clears `%LocalAppData%\CrashDumps`, `%SystemRoot%\Minidump`, `%SystemRoot%\LiveKernelReports`, and Windows Error Reporting (`WER`) queues.
4. **Windows Update & Delivery Optimization Cache:** Stops `wuauserv`/`bits`, clears `%SystemRoot%\SoftwareDistribution\Download`, restarts services, and runs `Delete-DeliveryOptimizationCache -Force`.
5. **Recycle Bin & DNS Cache:** Empties the Recycle Bin and runs `ipconfig /flushdns`.
6. **WinSxS Component Store Cleanup:** Runs `Dism.exe /Online /Cleanup-Image /StartComponentCleanup`.
7. **Disk Cleanup:** Runs unattended `cleanmgr /d %SystemDrive% /VERYLOWDISK`.
8. **Drive Optimization:** Runs `defrag /C /O` (automatically runs TRIM on SSDs and defragmentation on HDDs).

## Usage

1. Download [System_Cleanup_Optimize.bat](System_Cleanup_Optimize.bat).
2. Double-click (or single-click if enabled) and accept the UAC Administrator prompt.
3. Wait for all 8 steps to complete (the `Dism.exe` step may pause at `5%–20%` for a few minutes on the first run).

> **Note:** Empties the Recycle Bin permanently and deletes crash dumps/temp files.

## License

[MIT](LICENSE)
