import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetRequestScope: Hashable, Sendable, JSON.Coded {
        @Named("facetName")
        public var facetName: String
        @Named("facetValue")
        public var facetValue: String

        public init(facetName: String, facetValue: String) {
            self.facetName = facetName
            self.facetValue = facetValue
        }
    }
}
