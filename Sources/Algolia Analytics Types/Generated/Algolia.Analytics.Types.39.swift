import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbTestsVariantV2: Hashable, Sendable, JSON.Coded {
        public var index: String
        @Named("trafficPercentage")
        public var trafficPercentage: Int64
        public var description: String?

        public init(index: String, trafficPercentage: Int64, description: String? = nil) {
            self.index = index
            self.trafficPercentage = trafficPercentage
            self.description = description
        }
    }
}
