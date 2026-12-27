public import Algolia_Types

extension Algolia.Path.V1.Composition {
    public struct Rules: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
    }
}

extension Algolia.Path.V1.Composition {
    public var rules: Algolia.Path.V1.Composition.Rules { .init(contract: contract, compositionId: compositionId) }
}
