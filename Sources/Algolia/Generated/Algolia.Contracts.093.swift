public import Algolia_Types

extension Algolia.Path.V1 {
    public struct Model: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let model: String
    }
}

extension Algolia.Path.V1 {
    public func model(_ indexName: String, _ model: String) -> Algolia.Path.V1.Model { .init(contract: contract, indexName: indexName, model: model) }
}
