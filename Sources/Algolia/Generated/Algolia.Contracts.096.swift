public import Algolia_Types

extension Algolia.Path.V1.Model.Recommend {
    public struct Rules: Sendable {
        package let contract: AlgoliaContracts.API
        package let indexName: String
        package let model: String
    }
}

extension Algolia.Path.V1.Model.Recommend {
    public var rules: Algolia.Path.V1.Model.Recommend.Rules { .init(contract: contract, indexName: indexName, model: model) }
}
