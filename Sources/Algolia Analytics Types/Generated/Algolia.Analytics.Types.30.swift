import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopSearchesResponse: Hashable, Sendable, JSON.Coded {
        public var searches: [Algolia.Analytics.TopSearchesResponse.Searches]

        public init(searches: [Algolia.Analytics.TopSearchesResponse.Searches]) {
            self.searches = searches
        }
    }
}

extension Algolia.Analytics.TopSearchesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Searches: Hashable, Sendable, JSON.Coded {
        public var search: String
        public var count: Int64
        @Named("nbHits")
        public var nbHits: Int64

        public init(search: String, count: Int64, nbHits: Int64) {
            self.search = search
            self.count = count
            self.nbHits = nbHits
        }
    }
}
