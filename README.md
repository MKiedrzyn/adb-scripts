# Android testing scripts for Windows

I use these Windows scripts to record Android bugs and collect logs for bug reports.

## Before you start

1. Install Android SDK Platform Tools and add `adb` to your `PATH`.
2. Enable USB debugging on your device. Connect it to your computer and approve the prompt on the device.
3. Run `adb devices` and check that exactly one device is connected.

## Record a session

Run [record.bat](record.bat) from a folder where you can save files and reproduce the issue within 15 seconds. The script copies the MP4 recording to your computer and saves the Logcat output in a text file. Logcat can include entries from before the recording. Review both files for private information before sharing them.

## Capture a Yanosik screenshot

[yanosik_screenshot.bat](yanosik_screenshot.bat) launches the installed Yanosik app, waits eight seconds, swipes up and waits two more seconds before capturing a PNG. It copies the screenshot to the current directory. If the screenshot shows the wrong part of the screen, try changing the swipe coordinates or wait times.
