import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchDictionaryEntriesResponse: Hashable, Sendable, JSON.Coded {
        public var hits: [Algolia.DictionaryEntry]
        public var page: Int64
        @Named("nbHits")
        public var nbHits: Int64
        @Named("nbPages")
        public var nbPages: Int64

        public init(hits: [Algolia.DictionaryEntry], page: Int64, nbHits: Int64, nbPages: Int64) {
            self.hits = hits
            self.page = page
            self.nbHits = nbHits
            self.nbPages = nbPages
        }
    }
}
