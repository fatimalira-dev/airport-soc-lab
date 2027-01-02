# Power BI SOC Dashboard

## Purpose and data provenance

This optional Power BI reporting layer uses the repository's existing `data/airport-events.csv` fixture (130 synthetic rows). It does not connect to a live airport, live Splunk instance, or production security telemetry. Dashboard results describe only this deliberately constructed training dataset.

## Build the report in Power BI Desktop

1. Download `data/airport-events.csv` from this repository.
2. Open Power BI Desktop and choose **Get data > Text/CSV**.
3. Select the downloaded CSV and load it. Rename the table to **AirportEvents**.
4. Open **Modeling > New measure** and add the measures from [measures.dax](measures.dax), one at a time.
5. Set **Authentication Failure Rate** and **Firewall Block Rate** to Percentage format.
6. Create the visuals below and save the report as `Airport-SOC-KPI-Dashboard.pbix`.
7. Export a PDF or take a screenshot of the report and add it to this folder only after confirming the visuals in Power BI Desktop.

## Suggested one-page layout

### KPI cards
- Total Events
- Failed Logins
- Firewall Block Rate
- Distinct Destination Ports

### Charts
- Clustered column chart: event count by `event_type`
- Bar chart: firewall events by `action`
- Column chart: failed logins by `host` or `user`
- Table: `event_type`, `timestamp`, `host`, `user`, `action`, `dest_port`
- Cards: PowerShell Events and After-Shift Badge Events

### Slicers
- `event_type`
- `host`
- `action`

## Expected values for this fixture

| Measure | Expected value |
| --- | ---: |
| Total Events | 130 |
| Authentication Events | 8 |
| Failed Logins | 8 |
| Authentication Failure Rate | 100% |
| Firewall Events | 120 |
| Blocked Firewall Events | 120 |
| Firewall Block Rate | 100% |
| Distinct Destination Ports | 120 |
| PowerShell Events | 1 |
| After-Shift Badge Events | 1 |
| Repeated Authentication Groups | 1 |

The 100% rates are an artifact of the fixture: all eight authentication records are failures and all 120 firewall records are blocked. They are not representative operational baselines.

## Honest project status

The repository supplies the dataset, DAX measures and build instructions. A native `.pbix` report has not been generated or validated in Power BI Desktop yet. Do not describe this as a completed Power BI dashboard until you build and verify the report and add a genuine screenshot.
