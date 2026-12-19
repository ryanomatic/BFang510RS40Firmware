# Ride Trace 1.1 beta

Android 10+ local test APK for a single Jhoinrch RH02 Elite running STM32G431 SLCAN 100. Installation and the file chooser were verified on Android 13 on an Armor 22. Dashboard decoding passed desktop replay of 13,717 frames. Live dashboard operation and transfer to a receiving device still need field verification. No network permission, cloud sync or controller programming. No automatic CAN bitrate detection.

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

    javac -d build/ride/tests telemetry/android/src/Slcan.java telemetry/android/src/Telemetry.java telemetry/android/ParserTest.java telemetry/android/ReplayTest.java
    java -cp build/ride/tests io.ride.rh02.ParserTest
    powershell -File telemetry/android/build.ps1

## Dashboard and wireless export

The live panel uses provisional mappings from the [related Bafang protocol](https://github.com/OpenSourceEBike/Bafang_M500_M600/blob/main/CANBUS/readme.md) and the V4.1 Alpha throttle recording. It shows the display request, not a measured motor assist output. Speed, current and voltage update about four times per second. Torque input and cadence arrive about every two seconds. Missing reports expire. Raw torque is not calibrated in Nm.

Stop recording, tap Share saved ride and select a CSV. Choose Quick Share for a supported nearby receiver, or another installed file transfer app. Android handles the transfer. No wireless debugging is needed. CSVs can contain precise GPS coordinates.

For a matched comparison run the following in the repository root. A JSON file with the same stem and a firmware field supplies the label when --label is omitted.

    python tools/compare_rides.py alpha.csv candidate.csv --label "Alpha throttle" --label "Candidate"

The first recording alone cannot establish an improvement. Use comparable loads, durations and modes. Reports have insufficient time resolution for measuring engagement or cutoff delay.

For existing recordings, tools/ride_can.py inventories CAN IDs and intervals. tools/ride_timeline.py renders an HTML timeline and a decoded CSV for Bafang captures containing the expected message IDs. check_csv.py summarizes recording integrity without printing GPS coordinates. The Windows reconnect helper requires a paired Armor 22 and its last endpoint in the ignored build/ride/phone-endpoint.txt file.
