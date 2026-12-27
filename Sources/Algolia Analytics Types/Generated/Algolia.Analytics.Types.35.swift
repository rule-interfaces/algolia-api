import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopHitsResponseWithRevenueAnalytics: Hashable, Sendable, JSON.Coded {
        public var hits: [Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.Hits]

        public init(hits: [Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.Hits]) {
            self.hits = hits
        }
    }
}

extension Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.Hits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currencies: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var revenue: Double?

        public init(currency: String? = nil, revenue: Double? = nil) {
            self.currency = currency
            self.revenue = revenue
        }
    }
}

extension Algolia.Analytics.TopHitsResponseWithRevenueAnalytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hits: Hashable, Sendable, JSON.Coded {
        public var hit: String
        public var count: Int64
        @Named("trackedHitCount")
        public var trackedHitCount: Int64
        @Named("clickCount")
        public var clickCount: Int64
        @Named("conversionCount")
        public var conversionCount: Int64
        @Named("addToCartCount")
        public var addToCartCount: Int64
        @Named("purchaseCount")
        public var purchaseCount: Int64
        public var currencies: [String: Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.Hits.Currencies]
        @Named("clickThroughRate")
        public var clickThroughRate: Double?
        @Named("conversionRate")
        public var conversionRate: Double?
        @Named("addToCartRate")
        public var addToCartRate: Double?
        @Named("purchaseRate")
        public var purchaseRate: Double?

        public init(
            hit: String,
            count: Int64,
            trackedHitCount: Int64,
            clickCount: Int64,
            conversionCount: Int64,
            addToCartCount: Int64,
            purchaseCount: Int64,
            currencies: [String: Algolia.Analytics.TopHitsResponseWithRevenueAnalytics.Hits.Currencies],
            clickThroughRate: Double? = nil,
            conversionRate: Double? = nil,
            addToCartRate: Double? = nil,
            purchaseRate: Double? = nil
        ) {
            self.hit = hit
            self.count = count
            self.trackedHitCount = trackedHitCount
            self.clickCount = clickCount
            self.conversionCount = conversionCount
            self.addToCartCount = addToCartCount
            self.purchaseCount = purchaseCount
            self.currencies = currencies
            self.clickThroughRate = clickThroughRate
            self.conversionRate = conversionRate
            self.addToCartRate = addToCartRate
            self.purchaseRate = purchaseRate
        }
    }
}
