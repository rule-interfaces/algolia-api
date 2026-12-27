public import JSON

extension Algolia.Ingestion {
    public enum TaskInput: Hashable, Sendable, JSON.Coded {
        indirect case streamingInput(Algolia.Ingestion.StreamingInput)
        indirect case dockerStreamsInput(Algolia.Ingestion.DockerStreamsInput)
        indirect case shopifyInput(Algolia.Ingestion.ShopifyInput)
        case other(JSON)
    }
}

extension Algolia.Ingestion.TaskInput {
    public static var coder: Algolia.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Ingestion.has(json, ["metafields", "market"]) { return .shopifyInput(try Algolia.Ingestion.ShopifyInput.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["mapping"]) { return .streamingInput(try Algolia.Ingestion.StreamingInput.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["streams"]) { return .dockerStreamsInput(try Algolia.Ingestion.DockerStreamsInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .streamingInput(let value): try Algolia.Ingestion.StreamingInput.coder.json(value)
                case .dockerStreamsInput(let value): try Algolia.Ingestion.DockerStreamsInput.coder.json(value)
                case .shopifyInput(let value): try Algolia.Ingestion.ShopifyInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
