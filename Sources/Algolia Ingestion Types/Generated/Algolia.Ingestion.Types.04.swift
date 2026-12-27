import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Ingestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        @Named("nbPages")
        public var nbPages: Int64
        public var page: Int64
        @Named("nbItems")
        public var nbItems: Int64
        @Named("itemsPerPage")
        public var itemsPerPage: Int64

        public init(nbPages: Int64, page: Int64, nbItems: Int64, itemsPerPage: Int64) {
            self.nbPages = nbPages
            self.page = page
            self.nbItems = nbItems
            self.itemsPerPage = itemsPerPage
        }
    }
}
