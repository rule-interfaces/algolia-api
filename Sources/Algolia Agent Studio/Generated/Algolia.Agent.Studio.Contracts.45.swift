public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1 {
    public struct UserToken: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let userToken: String
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public func userToken(_ userToken: String) -> Algolia.Agent.Studio.Path.V1.UserToken { .init(contract: contract, userToken: userToken) }
}

extension Algolia.Agent.Studio.Path.V1.UserToken {
    public func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.UserDataResponse { try await self.contract.v1.userData.get(userToken: self.userToken) }

    public func delete() async throws(Algolia.Agent.Studio.Failure) { try await self.contract.v1.userData.delete(userToken: self.userToken) }
}
