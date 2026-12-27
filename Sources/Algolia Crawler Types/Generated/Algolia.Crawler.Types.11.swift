import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrawlersResponse: Hashable, Sendable, JSON.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var total: Int64?
        public var items: [Algolia.Crawler.CrawlersResponse.Items]?

        public init(itemsPerPage: Int64? = nil, page: Int64? = nil, total: Int64? = nil, items: [Algolia.Crawler.CrawlersResponse.Items]? = nil) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.total = total
            self.items = items
        }
    }
}

extension Algolia.Crawler.CrawlersResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
