public import JSON

extension Algolia {
    public enum ConsequenceQuery: Hashable, Sendable, JSON.Coded {
        indirect case consequenceQueryObject(Algolia.ConsequenceQueryObject)
        indirect case text(String)
        case other(JSON)
    }
}

extension Algolia.ConsequenceQuery {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .consequenceQueryObject(try Algolia.ConsequenceQueryObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .consequenceQueryObject(let value): try Algolia.ConsequenceQueryObject.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
