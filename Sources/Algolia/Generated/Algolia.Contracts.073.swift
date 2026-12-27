public import Algolia_Types

extension Algolia.Path.V1 {
    public struct Task: Sendable {
        package let contract: AlgoliaContracts.API
    }
}

extension Algolia.Path.V1 {
    public var task: Algolia.Path.V1.Task { .init(contract: contract) }
}
