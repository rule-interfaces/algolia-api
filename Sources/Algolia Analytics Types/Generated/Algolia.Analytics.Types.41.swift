import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantV2: Hashable, Sendable, JSON.Coded {
        @Named("addToCartCount")
        public var addToCartCount: Int64
        @Named("clickCount")
        public var clickCount: Int64
        @Named("conversionCount")
        public var conversionCount: Int64
        public var index: String
        @Named("purchaseCount")
        public var purchaseCount: Int64
        @Named("trafficPercentage")
        public var trafficPercentage: Int64
        @Named("addToCartRate")
        public var addToCartRate: Double?
        @Named("averageClickPosition")
        public var averageClickPosition: Double?
        @Named("clickThroughRate")
        public var clickThroughRate: Double?
        @Named("conversionRate")
        public var conversionRate: Double?
        public var currencies: [String: Algolia.Analytics.Currency]?
        public var description: String?
        @Named("estimatedSampleSize")
        public var estimatedSampleSize: Int64?
        @Named("filterEffects")
        public var filterEffects: Algolia.Analytics.FilterEffects?
        @Named("noResultCount")
        public var noResultCount: Int64?
        @Named("purchaseRate")
        public var purchaseRate: Double?
        @Named("searchCount")
        public var searchCount: Int64?
        @Named("trackedSearchCount")
        public var trackedSearchCount: Int64?
        @Named("userCount")
        public var userCount: Int64?
        @Named("trackedUserCount")
        public var trackedUserCount: Int64?

        public init(
            addToCartCount: Int64,
            clickCount: Int64,
            conversionCount: Int64,
            index: String,
            purchaseCount: Int64,
            trafficPercentage: Int64,
            addToCartRate: Double? = nil,
            averageClickPosition: Double? = nil,
            clickThroughRate: Double? = nil,
            conversionRate: Double? = nil,
            currencies: [String: Algolia.Analytics.Currency]? = nil,
            description: String? = nil,
            estimatedSampleSize: Int64? = nil,
            filterEffects: Algolia.Analytics.FilterEffects? = nil,
            noResultCount: Int64? = nil,
            purchaseRate: Double? = nil,
            searchCount: Int64? = nil,
            trackedSearchCount: Int64? = nil,
            userCount: Int64? = nil,
            trackedUserCount: Int64? = nil
        ) {
            self.addToCartCount = addToCartCount
            self.clickCount = clickCount
            self.conversionCount = conversionCount
            self.index = index
            self.purchaseCount = purchaseCount
            self.trafficPercentage = trafficPercentage
            self.addToCartRate = addToCartRate
            self.averageClickPosition = averageClickPosition
            self.clickThroughRate = clickThroughRate
            self.conversionRate = conversionRate
            self.currencies = currencies
            self.description = description
            self.estimatedSampleSize = estimatedSampleSize
            self.filterEffects = filterEffects
            self.noResultCount = noResultCount
            self.purchaseRate = purchaseRate
            self.searchCount = searchCount
            self.trackedSearchCount = trackedSearchCount
            self.userCount = userCount
            self.trackedUserCount = trackedUserCount
        }
    }
}
