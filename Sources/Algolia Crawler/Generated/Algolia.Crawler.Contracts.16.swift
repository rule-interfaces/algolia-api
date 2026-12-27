public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1 {
    public struct Crawlers: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
    }
}

extension Algolia.Crawler.Path.V1 {
    public var crawlers: Algolia.Crawler.Path.V1.Crawlers { .init(contract: contract) }
}

extension Algolia.Crawler.Path.V1.Crawlers {
    public func list(itemsPerPage: Int64? = nil, page: Int64? = nil, name: String? = nil, appId: String? = nil) async throws(Algolia.Crawler.Failure) -> Algolia.Crawler.CrawlersResponse {
        try await self.contract.v1.crawlers.list(AlgoliaCrawlerContracts.API.V1.Crawlers.Request.ListQuery(itemsPerPage: itemsPerPage, page: page, name: name, appId: appId))
    }

    public func create(name: String, config: Algolia.Crawler.Configuration) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Create {
        try await self.contract.v1.crawlers.create(AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Create(name: name, config: config))
    }
}
