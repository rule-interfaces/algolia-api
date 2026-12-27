public import Algolia_Types

extension Algolia.Path.V1.Index {
    public struct Task: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
    }
}

extension Algolia.Path.V1.Index {
    public var task: Algolia.Path.V1.Index.Task { .init(contract: contract, indexName: indexName) }
}
