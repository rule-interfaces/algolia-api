public import Algolia_Types

extension Algolia.Path.V1.Index {
    public struct Rules: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index {
    public var rules: Algolia.Path.V1.Index.Rules { .init(contract: contract, indexName: indexName) }
}
