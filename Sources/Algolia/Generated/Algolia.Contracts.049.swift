public import Algolia_Types

extension Algolia.Path {
    public struct V1: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path {
    public var v1: Algolia.Path.V1 { .init(contract: contract) }
}
