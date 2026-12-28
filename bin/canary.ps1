# Log Loss Detector emitter for Windows Universal Forwarders.
# Emits $Count numbered events per minute; Log Loss Detector for Splunk measures what arrives.
$Count = 10
$Now = [DateTimeOffset]::UtcNow
$Epoch = $Now.ToUnixTimeMilliseconds() / 1000.0
$Minute = [math]::Floor($Epoch / 60)
$Stamp = $Now.ToString("yyyy-MM-ddTHH:mm:ss.fff") + "+0000"
$HostName = $env:COMPUTERNAME
$Ts = $Epoch.ToString("0.000", [Globalization.CultureInfo]::InvariantCulture)
for ($i = 0; $i -lt $Count; $i++) {
    Write-Output "$Stamp canary_version=1 canary_host=$HostName canary_path=forwarder_windows canary_minute=$Minute canary_idx=$i canary_count=$Count canary_ts=$Ts"
}
