import Coder_Macros
public import JSON
public import JSON_Macros

extension Algolia.Crawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainsResponse: Hashable, Sendable, JSON.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        public var total: Int64?
        public var items: [Algolia.Crawler.DomainsResponse.Items]?

        public init(itemsPerPage: Int64? = nil, page: Int64? = nil, total: Int64? = nil, items: [Algolia.Crawler.DomainsResponse.Items]? = nil) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.total = total
            self.items = items
        }
    }
}

extension Algolia.Crawler.DomainsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        @Named("appId")
        public var appId: String?
        public var domain: String?
        public var validated: Bool?

        public init(appId: String? = nil, domain: String? = nil, validated: Bool? = nil) {
            self.appId = appId
            self.domain = domain
            self.validated = validated
        }
    }
}
