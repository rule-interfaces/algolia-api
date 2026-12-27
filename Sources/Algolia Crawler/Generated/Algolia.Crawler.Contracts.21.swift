public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item.Stats {
    public struct Urls: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Stats {
    public var urls: Algolia.Crawler.Path.V1.Crawlers.Item.Stats.Urls { .init(contract: contract, id: id) }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Stats.Urls {
    public func get() async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Stats.Urls.Reply.Get { try await self.contract.v1.crawlers.stats.urls.get(id: self.id) }
}
