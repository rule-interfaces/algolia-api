public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1.Unstable {
    public struct Context: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1.Unstable {
    public var context: Algolia.Agent.Studio.Path.V1.Unstable.Context { .init(contract: contract) }
}
