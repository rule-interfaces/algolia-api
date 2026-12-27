public import JSON

extension Algolia.Agent.Studio {
    public enum DistinctUnion: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case integer(Int64)
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.DistinctUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
