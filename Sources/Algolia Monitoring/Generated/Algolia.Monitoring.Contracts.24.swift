public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Indexing {
    public struct Item: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let clusters: String
    }
}

extension Algolia.Monitoring.Path.V1.Indexing {
    public func callAsFunction(_ clusters: String) -> Algolia.Monitoring.Path.V1.Indexing.Item { .init(contract: contract, clusters: clusters) }
}

extension Algolia.Monitoring.Path.V1.Indexing.Item {
    public func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Indexing.Reply.Get { try await self.contract.v1.indexing.get(clusters: self.clusters) }
}
