# Airport SOC Lab — Threat Detection

A simulated airport security operations center using Windows 11, Kali Linux, Sysmon and Splunk. This is an isolated educational lab, not a production airport system.

## Workflow
Windows endpoint telemetry → Sysmon / Windows Security logs → Splunk → detection searches → dashboard and incident review.

## Lab scope
- Investigate failed authentication (Windows Security Event ID 4625).
- Review PowerShell process activity and suspicious enumeration.
- Monitor simulated network reconnaissance and firewall events.
- Document findings and corrective actions.

## Reproduce locally
1. Prepare isolated Windows 11 and Kali Linux virtual machines.
2. Install Sysmon and configure Windows event collection in Splunk.
3. Confirm event ingestion before enabling detection searches.
4. Use synthetic events to validate detections and record results.

## Validation and documentation
Existing lab screenshots are pending privacy review before upload. The portfolio target is six or more validated detections and review of 100 or more simulated firewall events; supporting artifacts must be checked before these figures are presented as verified results.

No real passenger, employee, credential or production airport data belongs in this repository.
