public import JSON

extension Algolia.Query.Suggestions {
    public enum Languages: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Algolia.Query.Suggestions.Languages {
    public static var coder: Algolia.Query.Suggestions.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
