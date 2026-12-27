import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchSynonymsResponse: Hashable, Sendable, JSON.Coded {
        public var hits: [Algolia.SynonymHit]
        @Named("nbHits")
        public var nbHits: Int64
        @Rest
        public var additional: [String: JSON]

        public init(hits: [Algolia.SynonymHit], nbHits: Int64, additional: [String: JSON] = [:]) {
            self.hits = hits
            self.nbHits = nbHits
            self.additional = additional
        }
    }
}
