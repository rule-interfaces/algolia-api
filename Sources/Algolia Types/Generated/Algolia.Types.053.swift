import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCompositionsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [Algolia.Composition]
        @Named("nbPages")
        public var nbPages: Int64
        public var page: Int64
        @Named("hitsPerPage")
        public var hitsPerPage: Int64
        @Named("nbHits")
        public var nbHits: Int64

        public init(items: [Algolia.Composition], nbPages: Int64, page: Int64, hitsPerPage: Int64, nbHits: Int64) {
            self.items = items
            self.nbPages = nbPages
            self.page = page
            self.hitsPerPage = hitsPerPage
            self.nbHits = nbHits
        }
    }
}
