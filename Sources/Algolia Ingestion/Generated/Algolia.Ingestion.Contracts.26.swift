public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path {
    public struct V1: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path {
    public var v1: Algolia.Ingestion.Path.V1 { .init(contract: contract) }
}
