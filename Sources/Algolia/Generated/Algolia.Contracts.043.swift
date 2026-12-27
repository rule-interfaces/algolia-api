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

extension AlgoliaContracts.API.V1.Compositions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var batch: AlgoliaContracts.API.V1.Compositions.Rules.Batch { get }
            var search: AlgoliaContracts.API.V1.Compositions.Rules.Search { get }
            func get(compositionId: String, objectId: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Reply.GetHeaders, Algolia.CompositionRule>
            func replace(
                compositionId: String,
                objectId: String,
                _ request: AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Compositions.Rules.Reply.Replace>
            func delete(
                compositionId: String,
                objectId: String
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Rules.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Compositions.Rules.Reply.Delete>
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Compositions.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/compositions"
        \.compositionId
        "rules"
        \.objectId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Rules.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.CompositionRule.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Rules.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.CompositionRule.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/compositions"
        \.compositionId
        "rules"
        \.objectId
        HTTP.Body.json(AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Rules.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Compositions.Rules.Reply.Replace.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Rules.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Compositions.Rules.Reply.Replace.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/compositions"
        \.compositionId
        "rules"
        \.objectId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Rules.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Compositions.Rules.Reply.Delete.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Rules.Reply.DeleteHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Compositions.Rules.Reply.Delete.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var consequence: AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace.Consequence
        public var conditions: [Algolia.CompositionCondition]?
        public var description: String?
        public var enabled: Bool?
        public var validity: [Algolia.TimeRange]?
        public var tags: [String]?

        public init(
            objectId: String,
            consequence: AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace.Consequence,
            conditions: [Algolia.CompositionCondition]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            validity: [Algolia.TimeRange]? = nil,
            tags: [String]? = nil
        ) {
            self.objectId = objectId
            self.consequence = consequence
            self.conditions = conditions
            self.description = description
            self.enabled = enabled
            self.validity = validity
            self.tags = tags
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64

        public init(taskId: Int64) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64

        public init(taskId: Int64) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Consequence: Hashable, Sendable, JSON.Coded {
        public var behavior: Algolia.CompositionBehavior

        public init(behavior: Algolia.CompositionBehavior) {
            self.behavior = behavior
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply.ReplaceHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply.DeleteHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Rules.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
