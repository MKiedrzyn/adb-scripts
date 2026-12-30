# Android testing scripts for Windows

These batch files use Android Debug Bridge (ADB) to collect evidence for bug reports. Install Android SDK Platform Tools, put adb on your PATH, enable USB debugging and authorize the computer on your test device. Run **adb devices** to confirm that one device is connected.

## Record a session

Run [record.bat](record.bat) from a writable directory and reproduce the issue within 15 seconds. The script pulls a timestamped MP4 recording from the device and saves a Logcat snapshot as a text file. Logcat can include entries from before the recording. Review both files for private information before sharing them.

## Capture a Yanosik screenshot

[yanosik_screenshot.bat](yanosik_screenshot.bat) launches the installed Yanosik app, waits eight seconds, swipes up and waits two more seconds before capturing a PNG. It copies the screenshot to the current directory. Adjust the swipe coordinates and delays if the device layout or loading time differs.
