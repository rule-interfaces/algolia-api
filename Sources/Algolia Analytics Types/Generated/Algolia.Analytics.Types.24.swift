public import JSON

extension Algolia.Analytics {
    public enum AddABTestsVariant: Hashable, Sendable, JSON.Coded {
        indirect case abTestsVariant(Algolia.Analytics.AbTestsVariant)
        indirect case abTestsVariantSearchParams(Algolia.Analytics.AbTestsVariantSearchParams)
        case other(JSON)
    }
}

extension Algolia.Analytics.AddABTestsVariant {
    public static var coder: Algolia.Analytics.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Analytics.has(json, ["index", "trafficPercentage", "customSearchParameters"]) {
                    return .abTestsVariantSearchParams(try Algolia.Analytics.AbTestsVariantSearchParams.coder.parse(json: json))
                }
                if json.isObject && Algolia.Analytics.has(json, ["index", "trafficPercentage"]) { return .abTestsVariant(try Algolia.Analytics.AbTestsVariant.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .abTestsVariant(let value): try Algolia.Analytics.AbTestsVariant.coder.json(value)
                case .abTestsVariantSearchParams(let value): try Algolia.Analytics.AbTestsVariantSearchParams.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
