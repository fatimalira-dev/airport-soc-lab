# Validation checklist
Generate the CSV with PowerShell, import into Splunk index airport_lab, and run each search separately. Select an all-time search window for the fixed synthetic timestamps.
Expected fixture results (not observed test results): 120 blocked firewall records, eight failed authentication records, one PowerShell event, one after-shift badge event, and 120 distinct destination ports.
Record actual search results and sanitized screenshots before marking each detection validated. The script creates synthetic records only; it does not attempt authentication or scan a network.
