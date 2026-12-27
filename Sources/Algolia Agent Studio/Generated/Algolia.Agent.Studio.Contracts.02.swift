public import Algolia_Agent_Studio_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaAgentStudioContracts.API.V1.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AllowedDomains: AllowedDomains.Interface, Sendable {
        public protocol Interface {
            var bulk: AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk { get }
            func list(agentId: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AllowedDomainListResponse
            func create(
                agentId: String,
                _ request: AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Request.Create
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AllowedDomainResponse
            func get(agentId: String, domainId: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AllowedDomainResponse
            func delete(agentId: String, domainId: String) async throws(Algolia.Agent.Studio.Failure)
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/agents"
        \.agentId
        "allowed-domains"
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/agents"
        \.agentId
        "allowed-domains"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Request.Create.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/agents"
        \.agentId
        "allowed-domains"
        \.domainId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("agent-studio/1/agents/{}/allowed-domains/bulk")
        "agent-studio/1/agents"
        \.agentId
        "allowed-domains"
        \.domainId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}
