public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers {
    public struct Item: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers {
    public func callAsFunction(_ id: String) -> Algolia.Crawler.Path.V1.Crawlers.Item { .init(contract: contract, id: id) }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public func get(withConfig: Bool? = nil) async throws(Algolia.Crawler.Failure) -> Algolia.Crawler.GetCrawlerResponse {
        try await self.contract.v1.crawlers.get(id: self.id, AlgoliaCrawlerContracts.API.V1.Crawlers.Request.GetQuery(withConfig: withConfig))
    }

    public func update(name: String? = nil, config: Algolia.Crawler.Configuration? = nil) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Update {
        try await self.contract.v1.crawlers.update(id: self.id, AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Update(name: name, config: config))
    }

    public func delete() async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Delete { try await self.contract.v1.crawlers.delete(id: self.id) }

    public func run() async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Run { try await self.contract.v1.crawlers.run(id: self.id) }

    public func pause() async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Pause { try await self.contract.v1.crawlers.pause(id: self.id) }

    public func reindex() async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Reindex { try await self.contract.v1.crawlers.reindex(id: self.id) }

    public func test(url: String, config: Algolia.Crawler.PartialConfig? = nil) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Reply.Test {
        try await self.contract.v1.crawlers.test(id: self.id, AlgoliaCrawlerContracts.API.V1.Crawlers.Request.Test(url: url, config: config))
    }

    public func deleteRuns(_ request: [String]) async throws(Algolia.Crawler.Failure) -> [String] { try await self.contract.v1.crawlers.deleteRuns(id: self.id, request) }
}
