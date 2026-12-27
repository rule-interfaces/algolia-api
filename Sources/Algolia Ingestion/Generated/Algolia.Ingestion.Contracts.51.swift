public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1.Run {
    public struct Event: Sendable {
        package let contract: AlgoliaIngestionContracts.API
        package let runId: String
        package let eventId: String
    }
}

extension Algolia.Ingestion.Path.V1.Run {
    public func event(_ eventId: String) -> Algolia.Ingestion.Path.V1.Run.Event { .init(contract: contract, runId: runId, eventId: eventId) }
}

extension Algolia.Ingestion.Path.V1.Run.Event {
    public func get() async throws(Algolia.Ingestion.Failure) -> Algolia.Ingestion.Event { try await self.contract.v1.runs.events.get(runId: self.runId, eventId: self.eventId) }
}
