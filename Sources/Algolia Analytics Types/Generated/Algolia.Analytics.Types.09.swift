public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinimumDetectableEffectV2: Hashable, Sendable, JSON.Coded {
        public var size: Double
        public var metric: Algolia.Analytics.MinimumDetectableEffectV2.Metric

        public init(size: Double, metric: Algolia.Analytics.MinimumDetectableEffectV2.Metric) {
            self.size = size
            self.metric = metric
        }
    }
}

extension Algolia.Analytics.MinimumDetectableEffectV2.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addToCartRate": .addToCartRate
            case "clickThroughRate": .clickThroughRate
            case "conversionRate": .conversionRate
            case "purchaseRate": .purchaseRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addToCartRate: "addToCartRate"
        case .clickThroughRate: "clickThroughRate"
        case .conversionRate: "conversionRate"
        case .purchaseRate: "purchaseRate"
        case .other(let value): value
        }
    }
}

extension Algolia.Analytics.MinimumDetectableEffectV2 {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToCartRate
        case clickThroughRate
        case conversionRate
        case purchaseRate
        case other(String)
    }
}
