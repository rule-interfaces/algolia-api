public import JSON

extension Algolia {
    public enum InjectionMainSource: Hashable, Sendable, JSON.Coded {
        indirect case injectionMainSearchSource(Algolia.InjectionMainSearchSource)
        indirect case injectionMainRecommendSource(Algolia.InjectionMainRecommendSource)
        indirect case injectionMainExternalProviderSource(Algolia.InjectionMainExternalProviderSource)
        case other(JSON)
    }
}

extension Algolia.InjectionMainSource {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["search"]) { return .injectionMainSearchSource(try Algolia.InjectionMainSearchSource.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["recommend"]) { return .injectionMainRecommendSource(try Algolia.InjectionMainRecommendSource.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["externalProvider"]) { return .injectionMainExternalProviderSource(try Algolia.InjectionMainExternalProviderSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .injectionMainSearchSource(let value): try Algolia.InjectionMainSearchSource.coder.json(value)
                case .injectionMainRecommendSource(let value): try Algolia.InjectionMainRecommendSource.coder.json(value)
                case .injectionMainExternalProviderSource(let value): try Algolia.InjectionMainExternalProviderSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
