# Airport SOC Lab | Security Monitoring & Threat Detection

[![Lab validation](https://github.com/fatimalira-dev/airport-soc-lab/actions/workflows/ci.yml/badge.svg)](https://github.com/fatimalira-dev/airport-soc-lab/actions/workflows/ci.yml)

An educational security operations center (SOC) lab modeled on airport workstation monitoring. It demonstrates how endpoint logs become actionable security investigations. No production airport systems or passenger data are involved.

## Architecture

```mermaid
flowchart LR
 A[Windows 11 lab] --> B[Sysmon and Security logs]
 B --> C[Splunk Enterprise]
 D[Synthetic CSV fixture] --> C
 C --> E[Detection searches]
 E --> F[Monitoring dashboard]
 F --> G[Incident review]
```

## Original lab findings

The original lab photographs document two suspicious PowerShell events and three failed login attempts (Windows Event ID 4625). An enumeration alert was configured, but the evidence does not show a fired alert. These indicators warrant investigation rather than proving compromise.

![Original Splunk dashboard showing two suspicious PowerShell events and three failed login attempts](airport-dashboard-clear.png)

*Original lab photograph, cropped for readability and privacy.*

[Original evidence and explanations](docs/screenshots.md) | [Incident reviews](docs/incident-reports.md)

## Reproducible synthetic extension

| Detection | Expected fixture result |
| --- | --- |
| Failed authentication | 8 events |
| Repeated authentication failures | 1 account/host group |
| PowerShell process activity | 1 event |
| After-shift badge activity | 1 event |
| Port scan indicator | 120 distinct ports |
| Blocked firewall activity | 120 events |

The fixture contains 130 records in total. These are synthetic events, not additional historical lab observations.

## SOC metrics and KPIs

The synthetic extension includes KPI definitions and Splunk searches for event volume, authentication failure rate, firewall block rate, distinct destination ports and security indicators. Expected fixture values and measurement limitations are documented in [SOC Metrics & KPIs](docs/kpis.md); these are not production SOC performance metrics and remain pending live Splunk validation.

[Dedicated KPI searches](splunk/kpi-searches.spl)

## Power BI reporting layer

A Power BI build guide, DAX KPI measures, Power Query import template and report theme are provided in [docs/powerbi](docs/powerbi/README.md). These assets use the same 130-row synthetic CSV fixture. A native PBIX report and screenshot are not yet included; build and validate the report in Power BI Desktop before claiming a completed dashboard.

## Run the lab

1. Generate the fixture with `pwsh -File scripts/New-SyntheticEvents.ps1`.
2. Import the CSV into Splunk index `airport_lab` with CSV field extraction.
3. Run the searches individually using the All time range.
4. Import the dashboard XML into a Classic dashboard.

[Detailed setup](docs/setup.md) | [Detection searches](splunk/detections.spl) | [Dashboard XML](splunk/dashboard.xml)

## Testing

[GitHub Actions run #3](https://github.com/fatimalira-dev/airport-soc-lab/actions/runs/52700918352) completed successfully. The workflow executes the PowerShell generator, checks the total and four event counts, parses dashboard XML and checks six panels. Live execution of the new SPL searches and rendering of the new dashboard in Splunk remain unverified.

## Skills demonstrated

SIEM monitoring, Windows event analysis, Sysmon, SPL, PowerShell, incident documentation and automated validation.

This repository is an educational portfolio project. The historical lab and synthetic extension are deliberately distinguished.
