public import JSON

extension Algolia {
    public enum AroundRadius: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case all(String)
        case other(JSON)
    }
}

extension Algolia.AroundRadius {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("all")].contains(json) { return .all(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .all(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
