public import Algolia_Suggested_Actions_Types

extension Algolia.Suggested.Actions {
    public struct Path: Sendable {
        package let contract: AlgoliaSuggestedActionsContracts.API

        public init(_ api: AlgoliaSuggestedActionsContracts.API) { contract = api }
    }
}
