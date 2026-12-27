public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinimumDetectableEffect: Hashable, Sendable, JSON.Coded {
        public var size: Double
        public var metric: Algolia.Analytics.MinimumDetectableEffect.Metric

        public init(size: Double, metric: Algolia.Analytics.MinimumDetectableEffect.Metric) {
            self.size = size
            self.metric = metric
        }
    }
}

extension Algolia.Analytics.MinimumDetectableEffect.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "addToCartRate": .addToCartRate
            case "clickThroughRate": .clickThroughRate
            case "conversionRate": .conversionRate
            case "purchaseRate": .purchaseRate
            case "noResultsRate": .noResultsRate
            case "addToCartUsersRate": .addToCartUsersRate
            case "clickedUsersRate": .clickedUsersRate
            case "convertedUsersRate": .convertedUsersRate
            case "purchaseUsersRate": .purchaseUsersRate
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
        case .noResultsRate: "noResultsRate"
        case .addToCartUsersRate: "addToCartUsersRate"
        case .clickedUsersRate: "clickedUsersRate"
        case .convertedUsersRate: "convertedUsersRate"
        case .purchaseUsersRate: "purchaseUsersRate"
        case .other(let value): value
        }
    }
}

extension Algolia.Analytics.MinimumDetectableEffect {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToCartRate
        case clickThroughRate
        case conversionRate
        case purchaseRate
        case noResultsRate
        case addToCartUsersRate
        case clickedUsersRate
        case convertedUsersRate
        case purchaseUsersRate
        case other(String)
    }
}
