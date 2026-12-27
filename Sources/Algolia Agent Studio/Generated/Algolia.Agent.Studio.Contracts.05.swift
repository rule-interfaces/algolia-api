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
import JSON

extension AlgoliaAgentStudioContracts.API.V1.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Conversations: Conversations.Interface, Sendable {
        public protocol Interface {
            var export: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Export { get }
            func list(
                agentId: String,
                _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListQuery,
                _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListHeaders
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.PaginatedConversationsResponse
            func delete(agentId: String, _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.DeleteAgentIdQuery) async throws(Algolia.Agent.Studio.Failure)
            func get(
                agentId: String,
                conversationId: String,
                _ query: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetQuery,
                _ headers: AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetHeaders
            ) async throws(Algolia.Agent.Studio.Failure) -> Algolia.Agent.Studio.ConversationFullResponse
            func delete(agentId: String, conversationId: String) async throws(Algolia.Agent.Studio.Failure)
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations: HTTP.Interface {}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agent-studio/1/agents"
        \.agentId
        "conversations"
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListQuery.self)
        HTTP.Header.record(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListHeaders.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.DeleteAgentIdQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent-studio/1/agents"
        \.agentId
        "conversations"
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.DeleteAgentIdQuery.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("agent-studio/1/agents/{}/conversations/export")
        "agent-studio/1/agents"
        \.agentId
        "conversations"
        \.conversationId
        HTTP.Query.form(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetQuery.self)
        HTTP.Header.record(AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetHeaders.self)
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.DeleteAgentIdConversationId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agent-studio/1/agents"
        \.agentId
        "conversations"
        \.conversationId
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations {
    public enum Request {}
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        @Named("includeFeedback")
        public var includeFeedback: Bool?
        @Named("feedbackVote")
        public var feedbackVote: Int64?
        public var page: Int64?
        public var limit: Int64?
        @Named("includeImpactAnalytics")
        public var includeImpactAnalytics: Bool?
        public var clicked: Bool?
        public var converted: Bool?
        @Named("hasAlgoliaSearch")
        public var hasAlgoliaSearch: Bool?
        public var ephemeral: Bool?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            includeFeedback: Bool? = nil,
            feedbackVote: Int64? = nil,
            page: Int64? = nil,
            limit: Int64? = nil,
            includeImpactAnalytics: Bool? = nil,
            clicked: Bool? = nil,
            converted: Bool? = nil,
            hasAlgoliaSearch: Bool? = nil,
            ephemeral: Bool? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.includeFeedback = includeFeedback
            self.feedbackVote = feedbackVote
            self.page = page
            self.limit = limit
            self.includeImpactAnalytics = includeImpactAnalytics
            self.clicked = clicked
            self.converted = converted
            self.hasAlgoliaSearch = hasAlgoliaSearch
            self.ephemeral = ephemeral
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAlgoliaSecureUserToken: String?

        public init(xAlgoliaSecureUserToken: String? = nil) {
            self.xAlgoliaSecureUserToken = xAlgoliaSecureUserToken
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAgentIdQuery: Hashable, Sendable, Form.Coded {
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

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeFeedback")
        public var includeFeedback: Bool?
        @Named("includeMessageEvents")
        public var includeMessageEvents: Bool?
        @Named("includeImpactAnalytics")
        public var includeImpactAnalytics: Bool?

        public init(includeFeedback: Bool? = nil, includeMessageEvents: Bool? = nil, includeImpactAnalytics: Bool? = nil) {
            self.includeFeedback = includeFeedback
            self.includeMessageEvents = includeMessageEvents
            self.includeImpactAnalytics = includeImpactAnalytics
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAlgoliaSecureUserToken: String?

        public init(xAlgoliaSecureUserToken: String? = nil) {
            self.xAlgoliaSecureUserToken = xAlgoliaSecureUserToken
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListHeaders {
    public static var names: [String] { ["X-Algolia-Secure-User-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAlgoliaSecureUserToken: values.xAlgoliaSecureUserToken)
    }

    public var values: Values { .init(xAlgoliaSecureUserToken: xAlgoliaSecureUserToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Algolia-Secure-User-Token")
        public var xAlgoliaSecureUserToken: String?

        public init(xAlgoliaSecureUserToken: String? = nil) {
            self.xAlgoliaSecureUserToken = xAlgoliaSecureUserToken
        }
    }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetHeaders {
    public static var names: [String] { ["X-Algolia-Secure-User-Token"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAlgoliaSecureUserToken: values.xAlgoliaSecureUserToken)
    }

    public var values: Values { .init(xAlgoliaSecureUserToken: xAlgoliaSecureUserToken) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAgentStudioContracts.API.V1.Agents.Conversations.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("X-Algolia-Secure-User-Token")
        public var xAlgoliaSecureUserToken: String?

        public init(xAlgoliaSecureUserToken: String? = nil) {
            self.xAlgoliaSecureUserToken = xAlgoliaSecureUserToken
        }
    }
}
