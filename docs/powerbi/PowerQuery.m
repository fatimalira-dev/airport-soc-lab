// Power Query M: import the synthetic CSV from a local path.
// In Power BI Desktop: Get Data > Blank Query > Advanced Editor.
// Replace the path below with the location where you saved airport-events.csv.
let
    Source = Csv.Document(
        File.Contents("C:\\PATH\\TO\\airport-events.csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    ChangedTypes = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"timestamp", type datetimezone},
            {"event_type", type text},
            {"event_id", Int64.Type},
            {"user", type text},
            {"host", type text},
            {"process", type text},
            {"command", type text},
            {"after_shift", type text},
            {"src_ip", type text},
            {"dest_port", Int64.Type},
            {"action", type text}
        }
    )
in
    ChangedTypes
