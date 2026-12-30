@echo off
setlocal

:: Build the timestamp
set DATETIME=%date:~-4%%date:~3,2%%date:~0,2%_%time:~0,2%%time:~3,2%%time:~6,2%
set DATETIME=%DATETIME: =0%
set SCREEN=Screenshot_%DATETIME%.png

echo Launching Yanosik...
adb shell monkey -p pl.neptis.yanosik.mobi.android 1

echo Waiting 8 seconds for the app to load...
timeout /t 8

echo Swiping up...
adb shell input swipe 500 1500 500 500 300

echo Waiting 2 seconds after the swipe...
timeout /t 2

echo Taking a screenshot on the device...
adb shell screencap -p /sdcard/%SCREEN%

echo Copying the screenshot to the computer...
adb pull /sdcard/%SCREEN%

echo Screenshot saved as %SCREEN%
pause
