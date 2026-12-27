public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Incidents {
    public struct Item: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let clusters: String
    }
}

extension Algolia.Monitoring.Path.V1.Incidents {
    public func callAsFunction(_ clusters: String) -> Algolia.Monitoring.Path.V1.Incidents.Item { .init(contract: contract, clusters: clusters) }
}

extension Algolia.Monitoring.Path.V1.Incidents.Item {
    public func get() async throws(Algolia.Monitoring.Failure) -> AlgoliaMonitoringContracts.API.V1.Incidents.Reply.GetClusters { try await self.contract.v1.incidents.get(clusters: self.clusters) }
}
