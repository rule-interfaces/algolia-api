public import JSON

extension Algolia.Analytics {
    public enum AddABTestsVariantV2: Hashable, Sendable, JSON.Coded {
        indirect case abTestsVariantV2(Algolia.Analytics.AbTestsVariantV2)
        indirect case abTestsVariantSearchParamsV2(Algolia.Analytics.AbTestsVariantSearchParamsV2)
        case other(JSON)
    }
}

extension Algolia.Analytics.AddABTestsVariantV2 {
    public static var coder: Algolia.Analytics.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Algolia.Analytics.has(json, ["index", "trafficPercentage", "customSearchParameters"]) {
                    return .abTestsVariantSearchParamsV2(try Algolia.Analytics.AbTestsVariantSearchParamsV2.coder.parse(json: json))
                }
                if json.isObject && Algolia.Analytics.has(json, ["index", "trafficPercentage"]) { return .abTestsVariantV2(try Algolia.Analytics.AbTestsVariantV2.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .abTestsVariantV2(let value): try Algolia.Analytics.AbTestsVariantV2.coder.json(value)
                case .abTestsVariantSearchParamsV2(let value): try Algolia.Analytics.AbTestsVariantSearchParamsV2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
