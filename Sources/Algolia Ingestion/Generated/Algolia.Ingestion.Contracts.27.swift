public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path.V1 {
    public struct Push: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path.V1 {
    public var push: Algolia.Ingestion.Path.V1.Push { .init(contract: contract) }
}
