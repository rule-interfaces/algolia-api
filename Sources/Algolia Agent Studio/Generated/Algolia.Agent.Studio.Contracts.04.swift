public import Algolia_Agent_Studio_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func list(
                agentId: String,
                _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListQuery,
                _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListHeaders
            ) async throws(Algolia.Agent.Studio.Failure) -> [Algolia.Agent.Studio.ConversationFullResponse]
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/agents"
        \.agentId
        "conversations/export"
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListQuery.self)
        HTTP.Header.record(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListHeaders.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var ephemeral: Bool?

        public init(startDate: String? = nil, endDate: String? = nil, ephemeral: Bool? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.ephemeral = ephemeral
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAlgoliaSecureUserToken: String?

        public init(xAlgoliaSecureUserToken: String? = nil) {
            self.xAlgoliaSecureUserToken = xAlgoliaSecureUserToken
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListHeaders {
    public static var names: [String] { ["X-Algolia-Secure-User-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAlgoliaSecureUserToken: values.xAlgoliaSecureUserToken)
    }

    public var values: Values { .init(xAlgoliaSecureUserToken: xAlgoliaSecureUserToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Algolia-Secure-User-Token")
        public var xAlgoliaSecureUserToken: String?

        public init(xAlgoliaSecureUserToken: String? = nil) {
            self.xAlgoliaSecureUserToken = xAlgoliaSecureUserToken
        }
    }
}
