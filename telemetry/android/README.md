# Ride Trace 1.0 beta

Android 10+ local test APK for a single Jhoinrch RH02 Elite running STM32G431 SLCAN 100. The Android implementation is untested on a phone. No network permission, cloud sync or controller programming. No automatic CAN bitrate detection.

## First test

1. Copy build/ride/RideTrace.apk to the phone. Open in Files and approve installation for that source if prompted. Disable that source's install permission afterwards.
2. Connect only the RH02 to USB-C. Open Ride Trace, allow notifications and tap Allow USB. Enter a short label such as alpha_idle. Leave GPS off initially.
3. Start recording. Silent capture means V identity and MF, S5, OS acknowledgements succeeded. With no bike connected, zero CAN frames is expected. Check IMU count, lock the screen for a minute and unlock. Stop and save. Confirm the CSV contains accelerometer rows throughout.
4. For the first bus capture use a stationary bike, verified wiring and an already terminated bus with no extra terminator. The selected classic CAN rate is 250 kbit/s pending confirmation. Verify the frame count increases, then repeat with the screen locked. A USB disconnect may need renewed permission. If Android stops the service, check battery restrictions and repeat the stationary test.
5. Collect the CSV from Downloads/RideTrace. GPS is optional and records precise location. Use a non-sensitive label. Share only if appropriate. Avoid interacting with the screen while moving.

## Data

Rows share an Android elapsed-realtime nanosecond clock. CAN timestamps represent USB batch receipt. They cannot measure individual sub-millisecond arrival times. Use elapsed_ns to order events across threads. The last three fields depend on event type.

| Event | x | y | z |
|---|---|---|---|
| START | Unix time ms | | |
| OPEN / DISCONNECT | | | |
| CAN | | | |
| ACCEL | device X m/s^2 | Y | Z |
| GPS | latitude | longitude | speed m/s when available |
| GPS_META | horizontal accuracy m | altitude m when available | Unix time ms |
| END | parsed frames | dropped queue rows across all sources | malformed frames |

CAN columns contain SLCAN type, hex identifier, DLC and hex payload. Preserve leading zeros. Zero drops does not exclude losses upstream. The Android bulk USB API can return the same result on timeout and error. The USB counter covers detected disconnects and exceptions only. A missing END can indicate a partial file. No decoder or proof of real-world pedal latency yet.

## Build and test on Windows

Use build.ps1 with a kit directory containing a jdk17* folder, Android SDK platform android-35 and build tools folder android-15 (35.0.0). Output is in ride adjacent to the kit. The local development key in that ignored folder is for testing only. Keep it private for installing updates. No signing key is distributed.

    javac -d build/ride/tests telemetry/android/src/Slcan.java telemetry/android/ParserTest.java
    java -cp build/ride/tests io.ride.rh02.ParserTest
    powershell -File telemetry/android/build.ps1
