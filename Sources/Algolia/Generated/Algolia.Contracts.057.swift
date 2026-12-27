public import Algolia_Types

extension Algolia.Path.V1 {
    public struct Dictionaries: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1 {
    public var dictionaries: Algolia.Path.V1.Dictionaries { .init(contract: contract) }
}
