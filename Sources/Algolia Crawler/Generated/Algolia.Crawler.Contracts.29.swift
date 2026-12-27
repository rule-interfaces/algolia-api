public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1 {
    public struct LogId: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
        package let logId: String
    }
}

extension Algolia.Crawler.Path.V1 {
    public func logId(_ id: String, _ logId: String) -> Algolia.Crawler.Path.V1.LogId { .init(contract: contract, id: id, logId: logId) }
}
