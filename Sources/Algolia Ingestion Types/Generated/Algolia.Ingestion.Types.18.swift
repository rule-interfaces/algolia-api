public import JSON

extension Algolia.Ingestion {
    public enum SourceUpdateInput: Hashable, Sendable, JSON.Coded {
        indirect case sourceUpdateCommercetools(Algolia.Ingestion.SourceUpdateCommercetools)
        indirect case sourceJson(Algolia.Ingestion.SourceJSON)
        indirect case sourceCsv(Algolia.Ingestion.SourceCSV)
        indirect case sourceBigQuery(Algolia.Ingestion.SourceBigQuery)
        indirect case sourceGa4BigQueryExport(Algolia.Ingestion.SourceGA4BigQueryExport)
        indirect case sourceUpdateDocker(Algolia.Ingestion.SourceUpdateDocker)
        indirect case sourceUpdateShopify(Algolia.Ingestion.SourceUpdateShopify)
        indirect case sourceUpdateAlgoliaIndex(Algolia.Ingestion.SourceUpdateAlgoliaIndex)
        case other(JSON)
    }
}

extension Algolia.Ingestion.SourceUpdateInput {
    public static var coder: Algolia.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Ingestion.has(json, ["projectID", "datasetID", "tablePrefix"]) {
                    return .sourceGa4BigQueryExport(try Algolia.Ingestion.SourceGA4BigQueryExport.coder.parse(json: json))
                }
                if json.isObject && Algolia.Ingestion.has(json, ["projectID", "datasetID"]) { return .sourceBigQuery(try Algolia.Ingestion.SourceBigQuery.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["url"]) {
                    do throws(JSON.Error) {
                        return .sourceJson(try Algolia.Ingestion.SourceJSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Ingestion.has(json, ["url"]) { return .sourceCsv(try Algolia.Ingestion.SourceCSV.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["configuration"]) { return .sourceUpdateDocker(try Algolia.Ingestion.SourceUpdateDocker.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .sourceUpdateCommercetools(try Algolia.Ingestion.SourceUpdateCommercetools.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .sourceUpdateShopify(try Algolia.Ingestion.SourceUpdateShopify.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .sourceUpdateAlgoliaIndex(try Algolia.Ingestion.SourceUpdateAlgoliaIndex.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sourceUpdateCommercetools(let value): try Algolia.Ingestion.SourceUpdateCommercetools.coder.json(value)
                case .sourceJson(let value): try Algolia.Ingestion.SourceJSON.coder.json(value)
                case .sourceCsv(let value): try Algolia.Ingestion.SourceCSV.coder.json(value)
                case .sourceBigQuery(let value): try Algolia.Ingestion.SourceBigQuery.coder.json(value)
                case .sourceGa4BigQueryExport(let value): try Algolia.Ingestion.SourceGA4BigQueryExport.coder.json(value)
                case .sourceUpdateDocker(let value): try Algolia.Ingestion.SourceUpdateDocker.coder.json(value)
                case .sourceUpdateShopify(let value): try Algolia.Ingestion.SourceUpdateShopify.coder.json(value)
                case .sourceUpdateAlgoliaIndex(let value): try Algolia.Ingestion.SourceUpdateAlgoliaIndex.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
