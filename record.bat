@echo off
setlocal

:: Timestamped file names
set DATETIME=%date:~-4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%%time:~6,2%
set DATETIME=%DATETIME: =0%

set VIDEO=test_%DATETIME%.mp4
set LOG=logcat_%DATETIME%.txt

echo [INFO] Recording the screen for 15 seconds...
adb shell screenrecord --time-limit 15 /sdcard/%VIDEO%

echo [INFO] Copying the recording...
adb pull /sdcard/%VIDEO%

echo [INFO] Saving system logs...
adb logcat -d > %LOG%

echo [DONE] Output files: %VIDEO% and %LOG%
pause
