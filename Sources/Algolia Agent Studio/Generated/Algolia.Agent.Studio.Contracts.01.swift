public import Algolia_Agent_Studio_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(
                agentId: String,
                _ request: AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request.Create
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.AllowedDomainListResponse
            func delete(agentId: String, _ request: AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request.Delete) async throws(Algolia.Agent.Studio.Failure)
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/agents"
        \.agentId
        "allowed-domains/bulk"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request.Create.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent-studio/1/agents"
        \.agentId
        "allowed-domains/bulk"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request.Delete.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domains: [String]

        public init(domains: [String]) {
            self.domains = domains
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.AllowedDomains.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("domainIds")
        public var domainIds: [String]

        public init(domainIds: [String]) {
            self.domainIds = domainIds
        }
    }
}
