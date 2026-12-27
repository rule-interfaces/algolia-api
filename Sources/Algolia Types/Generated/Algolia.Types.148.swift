import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HierarchyPathEntry: Hashable, Sendable, JSON.Coded {
        @Named("facetName")
        public var facetName: String?
        @Named("facetValue")
        public var facetValue: String?
        public var depth: Int64?

        public init(facetName: String? = nil, facetValue: String? = nil, depth: Int64? = nil) {
            self.facetName = facetName
            self.facetValue = facetValue
            self.depth = depth
        }
    }
}
