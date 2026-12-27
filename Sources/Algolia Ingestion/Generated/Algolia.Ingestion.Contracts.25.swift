public import Algolia_Ingestion_Types

extension Algolia.Ingestion {
    public struct Path: Sendable {
        package let contract: AlgoliaIngestionContracts.API

        public init(_ api: AlgoliaIngestionContracts.API) { contract = api }
    }
}
