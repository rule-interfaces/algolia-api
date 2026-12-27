import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoFilteringResult: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("maxDepth")
        public var maxDepth: Int64?
        @Named("facetFilters")
        public var facetFilters: [Algolia.AutoFilteringFilterEntry]?
        @Named("optionalFilters")
        public var optionalFilters: [Algolia.AutoFilteringFilterEntry]?

        public init(enabled: Bool? = nil, maxDepth: Int64? = nil, facetFilters: [Algolia.AutoFilteringFilterEntry]? = nil, optionalFilters: [Algolia.AutoFilteringFilterEntry]? = nil) {
            self.enabled = enabled
            self.maxDepth = maxDepth
            self.facetFilters = facetFilters
            self.optionalFilters = optionalFilters
        }
    }
}
