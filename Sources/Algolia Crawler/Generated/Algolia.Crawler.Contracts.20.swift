public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public struct Stats: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public var stats: Algolia.Crawler.Path.V1.Crawlers.Item.Stats { .init(contract: contract, id: id) }
}
