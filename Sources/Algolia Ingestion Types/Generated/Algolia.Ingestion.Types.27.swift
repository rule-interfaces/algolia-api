public import JSON

extension Algolia.Ingestion {
    public enum TransformationInput: Hashable, Sendable, JSON.Coded {
        indirect case transformationCode(Algolia.Ingestion.TransformationCode)
        indirect case transformationNoCode(Algolia.Ingestion.TransformationNoCode)
        case other(JSON)
    }
}

extension Algolia.Ingestion.TransformationInput {
    public static var coder: Algolia.Ingestion.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Ingestion.has(json, ["code"]) { return .transformationCode(try Algolia.Ingestion.TransformationCode.coder.parse(json: json)) }
                if json.isObject && Algolia.Ingestion.has(json, ["steps"]) { return .transformationNoCode(try Algolia.Ingestion.TransformationNoCode.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .transformationCode(let value): try Algolia.Ingestion.TransformationCode.coder.json(value)
                case .transformationNoCode(let value): try Algolia.Ingestion.TransformationNoCode.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
