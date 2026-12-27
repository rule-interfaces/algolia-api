import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CrawlerConfigVersionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var total: Int64?
        public var items: [Algolia.Crawler.CrawlerConfigVersionsResponse.Items]?

        public init(itemsPerPage: Int64? = nil, page: Int64? = nil, total: Int64? = nil, items: [Algolia.Crawler.CrawlerConfigVersionsResponse.Items]? = nil) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.total = total
            self.items = items
        }
    }
}

extension Algolia.Crawler.CrawlerConfigVersionsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        @Named("createdAt")
        public var createdAt: String
        @Named("authorId")
        public var authorId: String

        public init(version: Int64, createdAt: String, authorId: String) {
            self.version = version
            self.createdAt = createdAt
            self.authorId = authorId
        }
    }
}
