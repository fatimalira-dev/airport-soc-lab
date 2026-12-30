# Incident review examples

## LAB-001 — PowerShell discovery
Historical lab evidence: original PDF pages 3–5 show a search for Get-ChildItem, a configured enumeration alert and a dashboard count of two PowerShell events. The alert screen does not show a fired event.
Assessment: discovery commands can be legitimate administrative activity. Review process context and authorization before escalation.
Recommended action: correlate with process creation and authentication logs; document whether activity was expected.

## LAB-002 — Failed authentication
Historical lab evidence: PDF pages 6–8 show three Windows Security Event ID 4625 events.
Assessment: failed authentication alone does not establish compromise.
Recommended action: review account context, source and subsequent successful logins; escalate repeated unexplained failures.

## LAB-003 — Firewall activity (synthetic exercise)
Expected fixture: 120 blocked firewall events from a documentation-range IP address with distinct destination ports.
Assessment: the pattern is designed to exercise a reconnaissance indicator. Actual Splunk results are pending.
Recommended action: review firewall policy and correlate with endpoint telemetry.

## LAB-004 — After-shift badge event (synthetic exercise)
Expected fixture: one after-shift badge record.
Recommended action: verify authorization and shift schedule before escalation. No real badge or employee data is used.
