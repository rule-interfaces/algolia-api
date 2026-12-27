public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.LogId {
    public struct Download: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
        package let logId: String
    }
}

extension Algolia.Crawler.Path.V1.LogId {
    public var download: Algolia.Crawler.Path.V1.LogId.Download { .init(contract: contract, id: id, logId: logId) }
}

extension Algolia.Crawler.Path.V1.LogId.Download {
    public func get() async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Download.Reply.Get {
        try await self.contract.v1.crawlers.download.get(id: self.id, logId: self.logId)
    }
}
