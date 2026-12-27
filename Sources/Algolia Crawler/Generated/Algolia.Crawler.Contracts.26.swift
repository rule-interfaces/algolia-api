public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public struct Tasks: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public var tasks: Algolia.Crawler.Path.V1.Crawlers.Item.Tasks { .init(contract: contract, id: id) }
}
