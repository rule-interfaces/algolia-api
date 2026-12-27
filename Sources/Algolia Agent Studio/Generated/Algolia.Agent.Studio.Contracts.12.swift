public import Algolia_Agent_Studio_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaAgentStudioContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecretKeys: SecretKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.ListQuery) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedSecretKeysResponse
            func create(_ request: AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.Create) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.SecretKeyResponse
            func get(secretKeyId: String) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.SecretKeyResponse
            func update(
                secretKeyId: String,
                _ request: AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.Update
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.SecretKeyResponse
            func delete(secretKeyId: String) async throws(Algolia.Agent.Studio.Failure)
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/secret-keys"
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.ListQuery.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agent-studio/1/secret-keys"
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.Create.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/secret-keys"
        \.secretKeyId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agent-studio/1/secret-keys"
        \.secretKeyId
        HTTP.Body.json(AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request.Update.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent-studio/1/secret-keys"
        \.secretKeyId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var limit: Int64?

        public init(page: Int64? = nil, limit: Int64? = nil) {
            self.page = page
            self.limit = limit
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("agentIds")
        public var agentIds: [String]?

        public init(name: String, agentIds: [String]? = nil) {
            self.name = name
            self.agentIds = agentIds
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.SecretKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("agentIds")
        public var agentIds: [String]?

        public init(name: String? = nil, agentIds: [String]? = nil) {
            self.name = name
            self.agentIds = agentIds
        }
    }
}
