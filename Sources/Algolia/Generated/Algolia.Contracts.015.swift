public import Algolia_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaContracts.API.V1.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var batch: AlgoliaContracts.API.V1.Indexes.Rules.Batch { get }
            var clear: AlgoliaContracts.API.V1.Indexes.Rules.Clear { get }
            var search: AlgoliaContracts.API.V1.Indexes.Rules.Search { get }
            func get(indexName: String, objectId: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Rules.Reply.GetHeaders, Algolia.Rule>
            func replace(
                indexName: String,
                objectId: String,
                _ query: AlgoliaContracts.API.V1.Indexes.Rules.Request.ReplaceQuery,
                _ request: AlgoliaContracts.API.V1.Indexes.Rules.Request.Replace
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Rules.Reply.ReplaceHeaders, Algolia.UpdatedAtResponse>
            func delete(
                indexName: String,
                objectId: String,
                _ query: AlgoliaContracts.API.V1.Indexes.Rules.Request.DeleteQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Indexes.Rules.Reply.DeleteHeaders, Algolia.UpdatedAtResponse>
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Indexes.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/indexes"
        \.indexName
        "rules"
        \.objectId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Rules.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.Rule.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Rules.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.Rule.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/indexes"
        \.indexName
        "rules"
        \.objectId
        HTTP.Query.form(AlgoliaContracts.API.V1.Indexes.Rules.Request.ReplaceQuery.self)
        HTTP.Body.json(AlgoliaContracts.API.V1.Indexes.Rules.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Rules.Reply.ReplaceHeaders>, HTTP.Reply.JSON<Algolia.UpdatedAtResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Rules.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(Algolia.UpdatedAtResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/indexes"
        \.indexName
        "rules"
        \.objectId
        HTTP.Query.form(AlgoliaContracts.API.V1.Indexes.Rules.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Indexes.Rules.Reply.DeleteHeaders>, HTTP.Reply.JSON<Algolia.UpdatedAtResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Indexes.Rules.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Algolia.UpdatedAtResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("forwardToReplicas")
        public var forwardToReplicas: Bool?

        public init(forwardToReplicas: Bool? = nil) {
            self.forwardToReplicas = forwardToReplicas
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var consequence: Algolia.Consequence
        public var conditions: [Algolia.Condition]?
        public var description: String?
        public var enabled: Bool?
        public var validity: [Algolia.TimeRange]?
        public var tags: [String]?
        public var scope: String?
        public var condition: Algolia.Condition?

        public init(
            objectId: String,
            consequence: Algolia.Consequence,
            conditions: [Algolia.Condition]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            validity: [Algolia.TimeRange]? = nil,
            tags: [String]? = nil,
            scope: String? = nil,
            condition: Algolia.Condition? = nil
        ) {
            self.objectId = objectId
            self.consequence = consequence
            self.conditions = conditions
            self.description = description
            self.enabled = enabled
            self.validity = validity
            self.tags = tags
            self.scope = scope
            self.condition = condition
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("forwardToReplicas")
        public var forwardToReplicas: Bool?

        public init(forwardToReplicas: Bool? = nil) {
            self.forwardToReplicas = forwardToReplicas
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply.ReplaceHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply.DeleteHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Indexes.Rules.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
