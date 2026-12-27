public import Algolia_Ingestion_Types

extension Algolia.Ingestion.Path {
    public struct V2: Sendable {
        package let contract: AlgoliaIngestionContracts.API
    }
}

extension Algolia.Ingestion.Path {
    public var v2: Algolia.Ingestion.Path.V2 { .init(contract: contract) }
}
