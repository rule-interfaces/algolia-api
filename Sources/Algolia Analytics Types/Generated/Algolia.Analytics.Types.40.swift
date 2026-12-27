import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbTestsVariantSearchParamsV2: Hashable, Sendable, JSON.Coded {
        public var index: String
        @Named("trafficPercentage")
        public var trafficPercentage: Int64
        @Named("customSearchParameters")
        public var customSearchParameters: JSON
        public var description: String?

        public init(index: String, trafficPercentage: Int64, customSearchParameters: JSON, description: String? = nil) {
            self.index = index
            self.trafficPercentage = trafficPercentage
            self.customSearchParameters = customSearchParameters
            self.description = description
        }
    }
}
