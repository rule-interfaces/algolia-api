public import JSON
public import JSON_Macros

extension Algolia.Analytics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopHitsResponse: Hashable, Sendable, JSON.Coded {
        public var hits: [Algolia.Analytics.TopHitsResponse.Hits]

        public init(hits: [Algolia.Analytics.TopHitsResponse.Hits]) {
            self.hits = hits
        }
    }
}

extension Algolia.Analytics.TopHitsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Hits: Hashable, Sendable, JSON.Coded {
        public var hit: String
        public var count: Int64

        public init(hit: String, count: Int64) {
            self.hit = hit
            self.count = count
        }
    }
}
