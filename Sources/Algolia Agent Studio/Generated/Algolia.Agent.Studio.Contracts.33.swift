public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1 {
    public struct UserData: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public var userData: Algolia.Agent.Studio.Path.V1.UserData { .init(contract: contract) }
}
