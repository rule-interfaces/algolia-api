import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Personalization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetsScoring: Hashable, Sendable, JSON.Coded {
        public var score: Int64
        @Named("facetName")
        public var facetName: String

        public init(score: Int64, facetName: String) {
            self.score = score
            self.facetName = facetName
        }
    }
}
