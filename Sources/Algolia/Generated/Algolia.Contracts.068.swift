public import Algolia_Types

extension Algolia.Path.V1 {
    public struct Security: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1 {
    public var security: Algolia.Path.V1.Security { .init(contract: contract) }
}
