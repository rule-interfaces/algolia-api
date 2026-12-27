public import JSON

extension Algolia {
    public enum CompositionBehavior: Hashable, Sendable, JSON.Coded {
        indirect case compositionInjectionBehavior(Algolia.CompositionInjectionBehavior)
        indirect case compositionMultifeedBehavior(Algolia.CompositionMultifeedBehavior)
        indirect case compositionPassthroughBehavior(Algolia.CompositionPassthroughBehavior)
        case other(JSON)
    }
}

extension Algolia.CompositionBehavior {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["injection"]) { return .compositionInjectionBehavior(try Algolia.CompositionInjectionBehavior.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["multifeed"]) { return .compositionMultifeedBehavior(try Algolia.CompositionMultifeedBehavior.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["passthrough"]) { return .compositionPassthroughBehavior(try Algolia.CompositionPassthroughBehavior.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .compositionInjectionBehavior(let value): try Algolia.CompositionInjectionBehavior.coder.json(value)
                case .compositionMultifeedBehavior(let value): try Algolia.CompositionMultifeedBehavior.coder.json(value)
                case .compositionPassthroughBehavior(let value): try Algolia.CompositionPassthroughBehavior.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
