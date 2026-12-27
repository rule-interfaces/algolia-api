public import Algolia_Crawler_Types

extension Algolia.Crawler.Path {
    public struct V1: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
    }
}

extension Algolia.Crawler.Path {
    public var v1: Algolia.Crawler.Path.V1 { .init(contract: contract) }
}
