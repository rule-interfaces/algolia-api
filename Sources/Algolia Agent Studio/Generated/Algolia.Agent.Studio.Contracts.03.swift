public import Algolia_Agent_Studio_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AlgoliaAgentStudioContracts.API.V1.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cache: Cache.Interface, Sendable {
        public protocol Interface {
            func delete(agentId: String, _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Request.DeleteQuery) async throws(Algolia.Agent.Studio.Failure)
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Cache: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent-studio/1/agents"
        \.agentId
        "cache"
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Request.DeleteQuery.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Cache {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Cache.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var before: String?

        public init(before: String? = nil) {
            self.before = before
        }
    }
}
