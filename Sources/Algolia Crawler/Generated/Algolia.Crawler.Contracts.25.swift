public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item.Config {
    public struct Version: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
        package let version: Int64
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Config {
    public func version(_ version: Int64) -> Algolia.Crawler.Path.V1.Crawlers.Item.Config.Version { .init(contract: contract, id: id, version: version) }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Config.Version {
    public func get() async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Reply.Get {
        try await self.contract.v1.crawlers.config.versions.get(id: self.id, version: self.version)
    }
}
