# SOC Metrics & KPIs

This page defines measurable KPIs for the **synthetic extension** of the Airport SOC Lab. Values below are expected fixture results, not production measurements or findings from the original photographed lab.

## KPI snapshot

| KPI | Calculation | Expected fixture value | Interpretation |
| --- | --- | ---: | --- |
| Events ingested | Count of all indexed fixture records | 130 | Expected dataset volume |
| Failed authentication events | Count of Event ID 4625 records | 8 | Authentication failures in the fixture |
| Authentication failure rate | Failed authentication events / all authentication events × 100 | 100% (8/8) | Every authentication record in this deliberately failure-only sample is a failure; not a real-world rate |
| Firewall block rate | Blocked firewall records / all firewall records × 100 | 100% (120/120) | Every firewall record in this fixture is marked blocked |
| Distinct destination ports | Distinct dest_port values in firewall records | 120 | Synthetic port-scan indicator; does not prove a real scan |
| PowerShell process events | Count of powershell.exe process records | 1 | One synthetic process event |
| After-shift badge events | Count of badge records with after_shift=true | 1 | One synthetic access event |

## Splunk KPI searches

Run each search separately after importing the CSV into `index=airport_lab`. Use **All time** because the fixture uses fixed timestamps.

### Total events ingested
```spl
index=airport_lab | stats count as total_events
```

### Authentication failure rate
```spl
index=airport_lab event_type=authentication
| eval failed=if(event_id=4625 OR action="failed",1,0)
| stats count as authentication_events sum(failed) as failed_events
| eval failure_rate_pct=round((failed_events/authentication_events)*100,2)
```

### Firewall block rate
```spl
index=airport_lab event_type=firewall
| eval blocked=if(action="blocked",1,0)
| stats count as firewall_events sum(blocked) as blocked_events
| eval block_rate_pct=round((blocked_events/firewall_events)*100,2)
```

### Event volume by category
```spl
index=airport_lab
| stats count as event_count by event_type
| sort - event_count
```

### Distinct destination ports
```spl
index=airport_lab event_type=firewall
| stats dc(dest_port) as distinct_destination_ports by src_ip
```

### Security indicators by category
```spl
index=airport_lab
| eval indicator=case(event_type="authentication" AND event_id=4625,"Failed authentication",event_type="process" AND process="powershell.exe","PowerShell process",event_type="badge" AND after_shift="true","After-shift badge",true(),null())
| where isnotnull(indicator)
| stats count as events by indicator
```

## Metrics not claimed

- **Mean time to detect (MTTD):** not calculated. The fixture has no independently established incident start time and detection timestamp.
- **Mean time to respond (MTTR):** not calculated. There are no response or containment timestamps.
- **True positive rate, false positive rate, precision, and recall:** not calculated. There is no labeled ground-truth dataset of benign and malicious events.
- **Operational availability or analyst productivity:** not measured by this lab.

These omissions are intentional. A KPI should only be reported when its required source data and calculation are available.

## Validation status

The counts above are derived from the repository's synthetic generator and are expected values. They must be confirmed by running the searches in Splunk before describing them as live-validated dashboard results.