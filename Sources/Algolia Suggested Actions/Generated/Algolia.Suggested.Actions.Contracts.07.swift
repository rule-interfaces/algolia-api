public import Algolia_Suggested_Actions_Types

extension Algolia.Suggested.Actions.Path {
    public struct V2: Sendable {
        package let contract: AlgoliaSuggestedActionsContracts.API
    }
}

extension Algolia.Suggested.Actions.Path {
    public var v2: Algolia.Suggested.Actions.Path.V2 { .init(contract: contract) }
}
