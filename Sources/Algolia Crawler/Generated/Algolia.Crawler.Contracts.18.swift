public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public struct Urls: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public var urls: Algolia.Crawler.Path.V1.Crawlers.Item.Urls { .init(contract: contract, id: id) }
}
