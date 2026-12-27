public import Algolia_Types

extension Algolia.Path.V1.Index {
    public struct Facets: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index {
    public var facets: Algolia.Path.V1.Index.Facets { .init(contract: contract, indexName: indexName) }
}
