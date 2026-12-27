public import Algolia_Types

extension Algolia.Path.V1.Dictionaries {
    public struct All: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1.Dictionaries {
    public var all: Algolia.Path.V1.Dictionaries.All { .init(contract: contract) }
}
