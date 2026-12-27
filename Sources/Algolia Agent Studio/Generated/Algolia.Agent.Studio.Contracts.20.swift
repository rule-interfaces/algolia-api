public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio {
    public struct Path: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API

        public init(_ api: AlgoliaAgentStudioContracts.API) { contract = api }
    }
}
