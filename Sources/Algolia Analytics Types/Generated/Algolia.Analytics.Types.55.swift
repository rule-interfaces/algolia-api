import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currency: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var revenue: Double?
        public var mean: Double?
        @Named("standardDeviation")
        public var standardDeviation: Double?
        @Named("winsorizedAmount")
        public var winsorizedAmount: Double?

        public init(currency: String? = nil, revenue: Double? = nil, mean: Double? = nil, standardDeviation: Double? = nil, winsorizedAmount: Double? = nil) {
            self.currency = currency
            self.revenue = revenue
            self.mean = mean
            self.standardDeviation = standardDeviation
            self.winsorizedAmount = winsorizedAmount
        }
    }
}
