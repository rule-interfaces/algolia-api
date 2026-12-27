public import JSON
public import JSON_Macros

extension Algolia {
    public enum AroundPrecision: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case list([Algolia.AroundPrecision.List])
        case other(JSON)
    }
}

extension Algolia.AroundPrecision {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Algolia.AroundPrecision.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .list(let value): try JSON.Array(Algolia.AroundPrecision.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Algolia.AroundPrecision {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var from: Int64?
        public var value: Int64?

        public init(from: Int64? = nil, value: Int64? = nil) {
            self.from = from
            self.value = value
        }
    }
}
