import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ABTestConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("minimumDetectableEffect")
        public var minimumDetectableEffect: Algolia.Analytics.MinimumDetectableEffect?
        public var filters: [Algolia.Analytics.MetricsFilter]?
        @Named("errorCorrection")
        public var errorCorrection: Algolia.Analytics.ABTestConfiguration.ErrorCorrection?
        public var method: Algolia.Analytics.ABTestConfiguration.Method?
        @Named("primaryMetric")
        public var primaryMetric: Algolia.Analytics.ABTestConfiguration.PrimaryMetric?

        public init(
            minimumDetectableEffect: Algolia.Analytics.MinimumDetectableEffect? = nil,
            filters: [Algolia.Analytics.MetricsFilter]? = nil,
            errorCorrection: Algolia.Analytics.ABTestConfiguration.ErrorCorrection? = nil,
            method: Algolia.Analytics.ABTestConfiguration.Method? = nil,
            primaryMetric: Algolia.Analytics.ABTestConfiguration.PrimaryMetric? = nil
        ) {
            self.minimumDetectableEffect = minimumDetectableEffect
            self.filters = filters
            self.errorCorrection = errorCorrection
            self.method = method
            self.primaryMetric = primaryMetric
        }
    }
}

extension Algolia.Analytics.ABTestConfiguration.ErrorCorrection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bonferroni": .bonferroni
            case "benjamini-hochberg": .benjaminiHochberg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bonferroni: "bonferroni"
        case .benjaminiHochberg: "benjamini-hochberg"
        case .other(let value): value
        }
    }
}

extension Algolia.Analytics.ABTestConfiguration.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bayesian": .bayesian
            case "frequentist": .frequentist
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bayesian: "bayesian"
        case .frequentist: "frequentist"
        case .other(let value): value
        }
    }
}

extension Algolia.Analytics.ABTestConfiguration.PrimaryMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add_to_cart_rate": .addToCartRate
            case "click_through_rate": .clickThroughRate
            case "conversion_rate": .conversionRate
            case "purchase_rate": .purchaseRate
            case "revenue_per_search": .revenuePerSearch
            case "add_to_cart_users_rate": .addToCartUsersRate
            case "clicked_users_rate": .clickedUsersRate
            case "converted_users_rate": .convertedUsersRate
            case "purchase_users_rate": .purchaseUsersRate
            case "users_with_no_results_rate": .usersWithNoResultsRate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .addToCartRate: "add_to_cart_rate"
        case .clickThroughRate: "click_through_rate"
        case .conversionRate: "conversion_rate"
        case .purchaseRate: "purchase_rate"
        case .revenuePerSearch: "revenue_per_search"
        case .addToCartUsersRate: "add_to_cart_users_rate"
        case .clickedUsersRate: "clicked_users_rate"
        case .convertedUsersRate: "converted_users_rate"
        case .purchaseUsersRate: "purchase_users_rate"
        case .usersWithNoResultsRate: "users_with_no_results_rate"
        case .other(let value): value
        }
    }
}

extension Algolia.Analytics.ABTestConfiguration {
    public enum ErrorCorrection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bonferroni
        case benjaminiHochberg
        case other(String)
    }
}

extension Algolia.Analytics.ABTestConfiguration {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bayesian
        case frequentist
        case other(String)
    }
}

extension Algolia.Analytics.ABTestConfiguration {
    public enum PrimaryMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case addToCartRate
        case clickThroughRate
        case conversionRate
        case purchaseRate
        case revenuePerSearch
        case addToCartUsersRate
        case clickedUsersRate
        case convertedUsersRate
        case purchaseUsersRate
        case usersWithNoResultsRate
        case other(String)
    }
}
