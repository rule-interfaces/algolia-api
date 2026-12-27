import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantSettings: Hashable, Sendable, JSON.Coded {
        @Named("variantId")
        public var variantId: Int64
        public var applied: Bool
        @Named("featuresSettings")
        public var featuresSettings: [Algolia.Analytics.FeatureSettings]?
        @Named("indexSettings")
        public var indexSettings: JSON?
        @Named("applyTimestamp")
        public var applyTimestamp: String?
        @Named("revertTimestamp")
        public var revertTimestamp: String?
        @Named("declaredTimestamp")
        public var declaredTimestamp: String?
        @Named("expiredTimestamp")
        public var expiredTimestamp: String?

        public init(
            variantId: Int64,
            applied: Bool,
            featuresSettings: [Algolia.Analytics.FeatureSettings]? = nil,
            indexSettings: JSON? = nil,
            applyTimestamp: String? = nil,
            revertTimestamp: String? = nil,
            declaredTimestamp: String? = nil,
            expiredTimestamp: String? = nil
        ) {
            self.variantId = variantId
            self.applied = applied
            self.featuresSettings = featuresSettings
            self.indexSettings = indexSettings
            self.applyTimestamp = applyTimestamp
            self.revertTimestamp = revertTimestamp
            self.declaredTimestamp = declaredTimestamp
            self.expiredTimestamp = expiredTimestamp
        }
    }
}
