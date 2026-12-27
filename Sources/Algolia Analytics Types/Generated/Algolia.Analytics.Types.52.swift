import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Variant: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var index: String
        @Named("trafficPercentage")
        public var trafficPercentage: Int64
        public var metrics: [Algolia.Analytics.MetricResult]
        @Named("estimatedSampleSize")
        public var estimatedSampleSize: Int64?
        public var metadata: Algolia.Analytics.VariantMetadata?
        @Named("customSearchParameters")
        public var customSearchParameters: JSON?

        public init(
            description: String,
            index: String,
            trafficPercentage: Int64,
            metrics: [Algolia.Analytics.MetricResult],
            estimatedSampleSize: Int64? = nil,
            metadata: Algolia.Analytics.VariantMetadata? = nil,
            customSearchParameters: JSON? = nil
        ) {
            self.description = description
            self.index = index
            self.trafficPercentage = trafficPercentage
            self.metrics = metrics
            self.estimatedSampleSize = estimatedSampleSize
            self.metadata = metadata
            self.customSearchParameters = customSearchParameters
        }
    }
}
