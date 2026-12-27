import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricMetadata: Hashable, Sendable, JSON.Coded {
        @Named("winsorizedValue")
        public var winsorizedValue: Double?
        public var mean: Double?
        @Named("userCount")
        public var userCount: Int64?

        public init(winsorizedValue: Double? = nil, mean: Double? = nil, userCount: Int64? = nil) {
            self.winsorizedValue = winsorizedValue
            self.mean = mean
            self.userCount = userCount
        }
    }
}
