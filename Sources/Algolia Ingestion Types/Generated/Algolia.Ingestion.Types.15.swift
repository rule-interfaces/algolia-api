public import JSON

extension Algolia.Ingestion {
    public enum SourceInput: Hashable, Sendable, JSON.Coded {
        indirect case sourceCommercetools(Algolia.Ingestion.SourceCommercetools)
        indirect case sourceBigCommerce(Algolia.Ingestion.SourceBigCommerce)
        indirect case sourceJson(Algolia.Ingestion.SourceJSON)
        indirect case sourceCsv(Algolia.Ingestion.SourceCSV)
        indirect case sourceBigQuery(Algolia.Ingestion.SourceBigQuery)
        indirect case sourceGa4BigQueryExport(Algolia.Ingestion.SourceGA4BigQueryExport)
        indirect case sourceDocker(Algolia.Ingestion.SourceDocker)
        indirect case sourceShopify(Algolia.Ingestion.SourceShopify)
        indirect case sourceAlgoliaIndex(Algolia.Ingestion.SourceAlgoliaIndex)
        case other(JSON)
    }
}

extension Algolia.Ingestion.SourceInput {
    public static var coder: Algolia.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Ingestion.has(json, ["projectID", "datasetID", "tablePrefix"]) {
                    return .sourceGa4BigQueryExport(try Algolia.Ingestion.SourceGA4BigQueryExport.coder.parse(json: json))
                }
                if json.isObject && Algolia.Ingestion.has(json, ["url", "projectKey"]) { return .sourceCommercetools(try Algolia.Ingestion.SourceCommercetools.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["projectID", "datasetID"]) { return .sourceBigQuery(try Algolia.Ingestion.SourceBigQuery.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["image", "configuration"]) { return .sourceDocker(try Algolia.Ingestion.SourceDocker.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["storeHash"]) { return .sourceBigCommerce(try Algolia.Ingestion.SourceBigCommerce.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["url"]) {
                    do throws(JSON.Error) {
                        return .sourceJson(try Algolia.Ingestion.SourceJSON.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Algolia.Ingestion.has(json, ["url"]) { return .sourceCsv(try Algolia.Ingestion.SourceCSV.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["shopURL"]) { return .sourceShopify(try Algolia.Ingestion.SourceShopify.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["indexName"]) { return .sourceAlgoliaIndex(try Algolia.Ingestion.SourceAlgoliaIndex.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sourceCommercetools(let value): try Algolia.Ingestion.SourceCommercetools.coder.json(value)
                case .sourceBigCommerce(let value): try Algolia.Ingestion.SourceBigCommerce.coder.json(value)
                case .sourceJson(let value): try Algolia.Ingestion.SourceJSON.coder.json(value)
                case .sourceCsv(let value): try Algolia.Ingestion.SourceCSV.coder.json(value)
                case .sourceBigQuery(let value): try Algolia.Ingestion.SourceBigQuery.coder.json(value)
                case .sourceGa4BigQueryExport(let value): try Algolia.Ingestion.SourceGA4BigQueryExport.coder.json(value)
                case .sourceDocker(let value): try Algolia.Ingestion.SourceDocker.coder.json(value)
                case .sourceShopify(let value): try Algolia.Ingestion.SourceShopify.coder.json(value)
                case .sourceAlgoliaIndex(let value): try Algolia.Ingestion.SourceAlgoliaIndex.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
