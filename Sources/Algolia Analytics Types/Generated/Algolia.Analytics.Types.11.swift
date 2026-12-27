import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EstimateABTestResponse: Hashable, Sendable, JSON.Coded {
        @Named("durationDays")
        public var durationDays: Int64?
        @Named("sampleSizes")
        public var sampleSizes: [Int64]?

        public init(durationDays: Int64? = nil, sampleSizes: [Int64]? = nil) {
            self.durationDays = durationDays
            self.sampleSizes = sampleSizes
        }
    }
}
