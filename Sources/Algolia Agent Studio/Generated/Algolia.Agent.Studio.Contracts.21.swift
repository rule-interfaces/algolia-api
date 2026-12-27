public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path {
    public struct V1: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path {
    public var v1: Algolia.Agent.Studio.Path.V1 { .init(contract: contract) }
}
