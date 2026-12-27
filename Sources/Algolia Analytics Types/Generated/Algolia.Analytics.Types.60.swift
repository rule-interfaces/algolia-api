import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricResult: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("updatedAt")
        public var updatedAt: String
        public var value: Double
        @Named("valueCIHigh")
        public var valueCiHigh: Double?
        @Named("valueCILow")
        public var valueCiLow: Double?
        @Named("pValue")
        public var pValue: Double?
        public var dimension: String?
        public var metadata: Algolia.Analytics.MetricMetadata?
        @Named("criticalValue")
        public var criticalValue: Double?
        public var significant: Bool?
        public var bayesian: Algolia.Analytics.BayesianMetricResult?

        public init(
            name: String,
            updatedAt: String,
            value: Double,
            valueCiHigh: Double? = nil,
            valueCiLow: Double? = nil,
            pValue: Double? = nil,
            dimension: String? = nil,
            metadata: Algolia.Analytics.MetricMetadata? = nil,
            criticalValue: Double? = nil,
            significant: Bool? = nil,
            bayesian: Algolia.Analytics.BayesianMetricResult? = nil
        ) {
            self.name = name
            self.updatedAt = updatedAt
            self.value = value
            self.valueCiHigh = valueCiHigh
            self.valueCiLow = valueCiLow
            self.pValue = pValue
            self.dimension = dimension
            self.metadata = metadata
            self.criticalValue = criticalValue
            self.significant = significant
            self.bayesian = bayesian
        }
    }
}
