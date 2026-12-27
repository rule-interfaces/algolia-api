import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VariantMetadata: Hashable, Sendable, JSON.Coded {
        @Named("filterEffects")
        public var filterEffects: Algolia.Analytics.FilterEffects?

        public init(filterEffects: Algolia.Analytics.FilterEffects? = nil) {
            self.filterEffects = filterEffects
        }
    }
}
