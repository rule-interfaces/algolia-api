import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Query.Suggestions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceIndex: Hashable, Sendable, JSON.Coded {
        @Named("indexName")
        public var indexName: String
        public var replicas: Bool?
        @Named("analyticsTags")
        public var analyticsTags: [String]?
        public var facets: [Algolia.Query.Suggestions.Facet]?
        @Named("minHits")
        public var minHits: Int64?
        @Named("minLetters")
        public var minLetters: Int64?
        public var generate: [[String]]?
        public var external: [String]?

        public init(
            indexName: String,
            replicas: Bool? = nil,
            analyticsTags: [String]? = nil,
            facets: [Algolia.Query.Suggestions.Facet]? = nil,
            minHits: Int64? = nil,
            minLetters: Int64? = nil,
            generate: [[String]]? = nil,
            external: [String]? = nil
        ) {
            self.indexName = indexName
            self.replicas = replicas
            self.analyticsTags = analyticsTags
            self.facets = facets
            self.minHits = minHits
            self.minLetters = minLetters
            self.generate = generate
            self.external = external
        }
    }
}
