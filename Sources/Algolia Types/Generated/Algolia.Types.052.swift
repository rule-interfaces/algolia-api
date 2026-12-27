public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompositionSearchResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Algolia.FeedResult]
        public var compositions: Algolia.CompositionsSearchResponse?
        public var errors: [Algolia.ProcessingError]?
        @Rest
        public var additional: [String: JSON]

        public init(results: [Algolia.FeedResult], compositions: Algolia.CompositionsSearchResponse? = nil, errors: [Algolia.ProcessingError]? = nil, additional: [String: JSON] = [:]) {
            self.results = results
            self.compositions = compositions
            self.errors = errors
            self.additional = additional
        }
    }
}
