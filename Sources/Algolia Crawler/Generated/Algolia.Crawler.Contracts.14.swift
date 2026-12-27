public import Algolia_Crawler_Types

extension Algolia.Crawler {
    public struct Path: Sendable {
        package let contract: AlgoliaCrawlerContracts.API

        public init(_ api: AlgoliaCrawlerContracts.API) { contract = api }
    }
}
