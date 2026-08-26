param($DurationInMinutes = 360)

$WScriptShell = New-Object -ComObject "WScript.Shell"
$TotalSeconds = $DurationInMinutes * 60
$IntervalSeconds = 60

Write-Host "Keeping PC active for $DurationInMinutes minutes..."
Write-Host "Press Ctrl+C to stop."

for ($i = 0; $i -lt ($TotalSeconds / $IntervalSeconds); $i++) {
    Start-Sleep -Seconds $IntervalSeconds
    $WScriptShell.SendKeys("{F15}")
}

Write-Host "Script finished."