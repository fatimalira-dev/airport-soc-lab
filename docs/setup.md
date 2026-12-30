# Setup and demonstration
1. Download the ready-to-import [airport-events.csv](../data/airport-events.csv), or run scripts/New-SyntheticEvents.ps1 in PowerShell to regenerate equivalent records.
2. In Splunk Enterprise, create index airport_lab and upload the CSV using CSV field extraction (source type csv). Use a synthetic input host such as lab-host. The CSV also contains its own host column. Confirm fields event_type, event_id, user, host, action, dest_port and after_shift are extracted.
3. Select All time and run each query in splunk/detections.spl individually (omit comment lines).
4. Create a Classic dashboard and paste splunk/dashboard.xml into its source editor.
5. Compare results against docs/validation.md. Save screenshots with identifiers removed.
6. For alert testing, use the relevant search as a scheduled alert with a time window matching the test events. Fixed historical fixture timestamps require an all-time window or fresh fixture timestamps.

This configuration is a draft until executed in Splunk. The synthetic fixture is separate from historical Windows event logs.
