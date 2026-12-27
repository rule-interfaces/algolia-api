import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BayesianMetricResult: Hashable, Sendable, JSON.Coded {
        @Named("probabilityToBeBetter")
        public var probabilityToBeBetter: Double?
        @Named("relativeEffectCILow")
        public var relativeEffectCiLow: Double?
        @Named("relativeEffectCIHigh")
        public var relativeEffectCiHigh: Double?
        public var evidence: Algolia.Analytics.MetricEvidence?

        public init(probabilityToBeBetter: Double? = nil, relativeEffectCiLow: Double? = nil, relativeEffectCiHigh: Double? = nil, evidence: Algolia.Analytics.MetricEvidence? = nil) {
            self.probabilityToBeBetter = probabilityToBeBetter
            self.relativeEffectCiLow = relativeEffectCiLow
            self.relativeEffectCiHigh = relativeEffectCiHigh
            self.evidence = evidence
        }
    }
}
