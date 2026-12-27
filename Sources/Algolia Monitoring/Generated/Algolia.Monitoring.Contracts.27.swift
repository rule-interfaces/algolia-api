public import Algolia_Monitoring_Types

extension Algolia.Monitoring.Path.V1.Reachability.Item {
    public struct Probes: Sendable {
        package let contract: AlgoliaMonitoringContracts.API
        package let clusters: String
    }
}

extension Algolia.Monitoring.Path.V1.Reachability.Item {
    public var probes: Algolia.Monitoring.Path.V1.Reachability.Item.Probes { .init(contract: contract, clusters: clusters) }
}

extension Algolia.Monitoring.Path.V1.Reachability.Item.Probes {
    public func get() async throws(Algolia.Monitoring.Failure) -> [String: [String: Bool]] { try await self.contract.v1.reachability.probes.get(clusters: self.clusters) }
}
