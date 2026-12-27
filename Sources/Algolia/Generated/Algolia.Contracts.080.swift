public import Algolia_Types

extension Algolia.Path.V1.Index {
    public struct Synonyms: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index {
    public var synonyms: Algolia.Path.V1.Index.Synonyms { .init(contract: contract, indexName: indexName) }
}
