public import Algolia_Types

extension Algolia.Path.V1.Indexes {
    public struct All: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Indexes {
    public var all: Algolia.Path.V1.Indexes.All { .init(contract: contract) }
}
