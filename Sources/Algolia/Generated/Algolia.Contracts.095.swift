public import Algolia_Types

extension Algolia.Path.V1.Model {
    public struct Recommend: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let model: String
    }
}

extension Algolia.Path.V1.Model {
    public var recommend: Algolia.Path.V1.Model.Recommend { .init(contract: contract, indexName: indexName, model: model) }
}
