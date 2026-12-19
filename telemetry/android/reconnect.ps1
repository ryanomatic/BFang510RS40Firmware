# Use the current authenticated Android transport even if Wi-Fi changes the port.
$adb = Join-Path $PSScriptRoot '..\..\build\kit\platform-tools\adb.exe'
$dir = Join-Path $PSScriptRoot '..\..\build\ride'
$file = Join-Path $dir 'phone-endpoint.txt'
$last = (Get-Content -LiteralPath $file -ErrorAction Stop).Trim()
$ip = [regex]::Escape($last.Split(':')[0])
$pattern = "_adb-tls-connect\._tcp\s+(${ip}:\d+)$"
$targets = @()
foreach ($line in (& $adb devices -l)) {
    if ($line -match '^(.+?)\s+device\s+product:Armor_22\s+model:Armor_22\s' -and
        ($Matches[1] -like 'adb-*._adb-tls-connect._tcp' -or $Matches[1] -eq $last)) {
        $targets += $Matches[1]
    }
}
foreach ($line in (& $adb mdns services)) {
    if ($line.Trim() -match $pattern) { $targets += $Matches[1] }
}
$targets += $last
foreach ($target in ($targets | Select-Object -Unique)) {
    if ((& $adb -s $target get-state 2>$null) -ne 'device') {
        if ($target -like 'adb-*') { continue }
        & $adb connect $target | Out-Null
    }
    if ((& $adb -s $target shell getprop ro.product.model 2>$null) -eq 'Armor 22') {
        if ($target -notlike 'adb-*') { Set-Content -LiteralPath $file -Value $target }
        Write-Output $target
        return
    }
}
throw 'Armor 22 offline. Check Wireless debugging and the phone Wi-Fi connection.'
