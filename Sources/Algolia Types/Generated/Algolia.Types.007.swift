public import JSON

extension Algolia {
    public enum TypoTolerance: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case choice(Algolia.TypoTolerance.Choice)
        case other(JSON)
    }
}

extension Algolia.TypoTolerance.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "min": .min
            case "strict": .strict
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .min: "min"
        case .strict: "strict"
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Algolia.TypoTolerance {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("min"), .string("strict"), .string("true"), .string("false")].contains(json) { return .choice(try Algolia.TypoTolerance.Choice.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .choice(let value): try Algolia.TypoTolerance.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Algolia.TypoTolerance {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case min
        case strict
        case `true`
        case `false`
        case other(String)
    }
}
