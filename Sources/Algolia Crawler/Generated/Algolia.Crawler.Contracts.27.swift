public import Algolia_Crawler_Types

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public struct Task: Sendable {
        package let contract: AlgoliaCrawlerContracts.API
        package let id: String
        package let taskId: String
    }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item {
    public func task(_ taskId: String) -> Algolia.Crawler.Path.V1.Crawlers.Item.Task { .init(contract: contract, id: id, taskId: taskId) }
}

extension Algolia.Crawler.Path.V1.Crawlers.Item.Task {
    public func get() async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Tasks.Reply.Get {
        try await self.contract.v1.crawlers.tasks.get(id: self.id, taskId: self.taskId)
    }

    public func cancel() async throws(Algolia.Crawler.Failure) { try await self.contract.v1.crawlers.tasks.cancel(id: self.id, taskId: self.taskId) }
}
