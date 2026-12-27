public import Algolia_Types

extension Algolia.Path.V1.Model {
    public struct Task: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let model: String
    }
}

extension Algolia.Path.V1.Model {
    public var task: Algolia.Path.V1.Model.Task { .init(contract: contract, indexName: indexName, model: model) }
}
