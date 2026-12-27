public import Algolia_Types

extension Algolia.Path.V1.Composition {
    public struct Task: Sendable {
        package let contract: AlgoliaContracts.API
        package let compositionId: String
    }
}

extension Algolia.Path.V1.Composition {
    public var task: Algolia.Path.V1.Composition.Task { .init(contract: contract, compositionId: compositionId) }
}
