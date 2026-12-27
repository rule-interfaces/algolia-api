import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParamsConsequence: Hashable, Sendable, JSON.Coded {
        @Named("automaticFacetFilters")
        public var automaticFacetFilters: [Algolia.AutoFacetFilter]?
        public var filters: String?
        @Named("optionalFilters")
        public var optionalFilters: [String]?

        public init(automaticFacetFilters: [Algolia.AutoFacetFilter]? = nil, filters: String? = nil, optionalFilters: [String]? = nil) {
            self.automaticFacetFilters = automaticFacetFilters
            self.filters = filters
            self.optionalFilters = optionalFilters
        }
    }
}
