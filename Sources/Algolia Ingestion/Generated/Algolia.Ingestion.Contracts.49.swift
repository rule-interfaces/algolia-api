public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1 {
    public struct Run: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let runId: String
    }
}

extension Algolia.Ingestion.Path.V1 {
    public func run(_ runId: String) -> Algolia.Ingestion.Path.V1.Run { .init(contract: contract, runId: runId) }
}

extension Algolia.Ingestion.Path.V1.Run {
    public func get() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Run { try await self.contract.v1.runs.get(runId: self.runId) }
}
