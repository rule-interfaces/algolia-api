public import Algolia_Types

extension Algolia.Path.V1.Compositions {
    public struct All: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Compositions {
    public var all: Algolia.Path.V1.Compositions.All { .init(contract: contract) }
}
