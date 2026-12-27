public import JSON

extension Algolia.Agent.Studio {
    public enum AroundPrecisionUnion: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case list([[String: Int64]])
        case other(JSON)
    }
}

extension Algolia.Agent.Studio.AroundPrecisionUnion {
    public static var coder: Algolia.Agent.Studio.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.Dictionary(Int64.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .list(let value): try JSON.Array(JSON.Dictionary(Int64.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
