param([string]$Output = "airport-events.csv")
$events = @(
  1..120 | ForEach-Object {
    [pscustomobject]@{ timestamp="2026-01-01T12:00:00Z"; event_type="firewall"; event_id=0; user=""; host="lab-host"; process=""; command=""; after_shift="false"; src_ip="192.0.2.10"; dest_port=(1000+$_); action="blocked" }
  }
  1..8 | ForEach-Object {
    [pscustomobject]@{ timestamp="2026-01-01T12:01:00Z"; event_type="authentication"; event_id=4625; user="demo-user"; host="lab-host"; process=""; command=""; after_shift="false"; src_ip="192.0.2.20"; dest_port=0; action="failed" }
  }
  [pscustomobject]@{ timestamp="2026-01-01T12:02:00Z"; event_type="process"; event_id=1; user="demo-user"; host="lab-host"; process="powershell.exe"; command="Get-Process"; after_shift="false"; src_ip=""; dest_port=0; action="observed" }
  [pscustomobject]@{ timestamp="2026-01-01T23:00:00Z"; event_type="badge"; event_id=0; user="demo-user"; host="lab-door"; process=""; command=""; after_shift="true"; src_ip=""; dest_port=0; action="observed" }
)
$events | Export-Csv -Path $Output -NoTypeInformation
