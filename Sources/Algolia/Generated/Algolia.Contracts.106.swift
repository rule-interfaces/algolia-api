public import Algolia_Types

extension Algolia.Path.V1.Composition {
    public struct Facets: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
    }
}

extension Algolia.Path.V1.Composition {
    public var facets: Algolia.Path.V1.Composition.Facets { .init(contract: contract, compositionId: compositionId) }
}
