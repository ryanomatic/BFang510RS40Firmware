param([string]$Kit="$PSScriptRoot\..\..\build\kit")
$ErrorActionPreference='Stop'
$Kit=(Resolve-Path $Kit).Path
$env:JAVA_HOME=(Get-ChildItem $Kit -Directory -Filter 'jdk17*' | Select-Object -First 1).FullName
$env:Path="$env:JAVA_HOME\bin;$Kit\android-15;$env:Path"
$api="$Kit\android-35\android.jar"
$out="$Kit\..\ride"
New-Item -ItemType Directory -Force "$out\classes" | Out-Null
function Check-Result { if ($LASTEXITCODE -ne 0) { throw "Build step failed $LASTEXITCODE" } }
$a=(Get-ChildItem "$PSScriptRoot\src\*.java").FullName
javac -source 8 -target 8 -bootclasspath "$Kit\android-15\core-lambda-stubs.jar;$api" -d "$out\classes" $a
Check-Result
jar cf "$out\code.jar" -C "$out\classes" .
Check-Result
java -cp "$Kit\android-15\lib\d8.jar" com.android.tools.r8.D8 --min-api 29 --lib $api --output $out "$out\code.jar"
Check-Result
aapt2 link -I $api --manifest "$PSScriptRoot\AndroidManifest.xml" -o "$out\raw.apk"
Check-Result
jar uf "$out\raw.apk" -C $out classes.dex
Check-Result
zipalign -f 4 "$out\raw.apk" "$out\aligned.apk"
Check-Result
$key="$out\dev.p12"
if (!(Test-Path $key)) {
 keytool -genkeypair -keystore $key -storepass android -alias ride -keyalg RSA -keysize 2048 -validity 3650 -dname "CN=Ride Trace Local Test"
 Check-Result
}
$apk="$out\RideTrace.apk"
java -jar "$Kit\android-15\lib\apksigner.jar" sign --ks $key --ks-pass pass:android --out $apk "$out\aligned.apk"
Check-Result
java -jar "$Kit\android-15\lib\apksigner.jar" verify --verbose $apk
Check-Result
Get-FileHash $apk
