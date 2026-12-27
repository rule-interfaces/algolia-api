import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ABTestConfigurationV2: Hashable, Sendable, JSON.Coded {
        @Named("featureFilters")
        public var featureFilters: Algolia.Analytics.FeatureFilters?
        public var outliers: Algolia.Analytics.Outliers?
        @Named("emptySearch")
        public var emptySearch: Algolia.Analytics.EmptySearch?
        @Named("minimumDetectableEffect")
        public var minimumDetectableEffect: Algolia.Analytics.MinimumDetectableEffectV2?

        public init(
            featureFilters: Algolia.Analytics.FeatureFilters? = nil,
            outliers: Algolia.Analytics.Outliers? = nil,
            emptySearch: Algolia.Analytics.EmptySearch? = nil,
            minimumDetectableEffect: Algolia.Analytics.MinimumDetectableEffectV2? = nil
        ) {
            self.featureFilters = featureFilters
            self.outliers = outliers
            self.emptySearch = emptySearch
            self.minimumDetectableEffect = minimumDetectableEffect
        }
    }
}
