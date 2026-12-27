public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item.Config {
    public struct Versions: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Config {
    public var versions: Algolia.Crawler.Path.V1.Crawlers.Item.Config.Versions { .init(contract: contract, id: id) }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Config.Versions {
    public func list(itemsPerPage: Int64? = nil, page: Int64? = nil) async throws(Algolia.Crawler.Failure) -> Algolia.Crawler.CrawlerConfigVersionsResponse {
        try await self.contract.v1.crawlers.config.versions.list(id: self.id, AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Request.ListQuery(itemsPerPage: itemsPerPage, page: page))
    }
}
