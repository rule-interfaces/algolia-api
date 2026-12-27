public import JSON

extension Algolia {
    public enum InjectedItemSource: Hashable, Sendable, JSON.Coded {
        indirect case injectedItemSearchSource(Algolia.InjectedItemSearchSource)
        indirect case injectedItemExternalSource(Algolia.InjectedItemExternalSource)
        indirect case injectedItemRecommendSource(Algolia.InjectedItemRecommendSource)
        indirect case injectedItemExternalProviderSource(Algolia.InjectedItemExternalProviderSource)
        case other(JSON)
    }
}

extension Algolia.InjectedItemSource {
    public static var coder: Algolia.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.has(json, ["search"]) { return .injectedItemSearchSource(try Algolia.InjectedItemSearchSource.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["external"]) { return .injectedItemExternalSource(try Algolia.InjectedItemExternalSource.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["recommend"]) { return .injectedItemRecommendSource(try Algolia.InjectedItemRecommendSource.coder.parse(json: json)) }
                if json.isObject && Algolia.has(json, ["externalProvider"]) { return .injectedItemExternalProviderSource(try Algolia.InjectedItemExternalProviderSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .injectedItemSearchSource(let value): try Algolia.InjectedItemSearchSource.coder.json(value)
                case .injectedItemExternalSource(let value): try Algolia.InjectedItemExternalSource.coder.json(value)
                case .injectedItemRecommendSource(let value): try Algolia.InjectedItemRecommendSource.coder.json(value)
                case .injectedItemExternalProviderSource(let value): try Algolia.InjectedItemExternalProviderSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
