public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public struct CrawlRuns: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public var crawlRuns: Algolia.Crawler.Path.V1.Crawlers.Item.CrawlRuns { .init(contract: contract, id: id) }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.CrawlRuns {
    public func list(
        from: String? = nil,
        until: String? = nil,
        status: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Status? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        order: AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery.Order? = nil
    ) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Reply.List {
        try await self.contract.v1.crawlers.crawlRuns.list(
            id: self.id,
            AlgoliaCrawlerContracts.API.V1.Crawlers.CrawlRuns.Request.ListQuery(from: from, until: until, status: status, limit: limit, offset: offset, order: order)
        )
    }
}
