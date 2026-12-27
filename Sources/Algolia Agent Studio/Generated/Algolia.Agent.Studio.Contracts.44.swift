public import Algolia_Agent_Studio_Types

extension Algolia.Agent.Studio.Path.V1 {
    public struct SecretKey: Sendable {
        package let contract: AlgoliaAgentStudioContracts.API
        package let secretKeyId: String
    }
}

extension Algolia.Agent.Studio.Path.V1 {
    public func secretKey(_ secretKeyId: String) -> Algolia.Agent.Studio.Path.V1.SecretKey { .init(contract: contract, secretKeyId: secretKeyId) }
}

extension Algolia.Agent.Studio.Path.V1.SecretKey {
    public func get() async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.SecretKeyResponse { try await self.contract.v1.secretKeys.get(secretKeyId: self.secretKeyId) }

    public func update(name: String? = nil, agentIds: [String]? = nil) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.SecretKeyResponse {
        try await self.contract.v1.secretKeys.update(secretKeyId: self.secretKeyId, AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.Update(name: name, agentIds: agentIds))
    }

    public func delete() async throws(Algolia.Agent.Studio.Failure) { try await self.contract.v1.secretKeys.delete(secretKeyId: self.secretKeyId) }
}
