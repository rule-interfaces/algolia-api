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

extension AlgoliaContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compositions: Compositions.Interface, Sendable {
        public protocol Interface {
            var facets: AlgoliaContracts.API.V1.Compositions.Facets { get }
            var all: AlgoliaContracts.API.V1.Compositions.All { get }
            var rules: AlgoliaContracts.API.V1.Compositions.Rules { get }
            var task: AlgoliaContracts.API.V1.Compositions.Task { get }
            func run(
                compositionId: String,
                _ request: AlgoliaContracts.API.V1.Compositions.Request.Run
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.RunHeaders, Algolia.CompositionSearchResponse>
            func list(
                _ query: AlgoliaContracts.API.V1.Compositions.Request.ListQuery
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.ListHeaders, Algolia.ListCompositionsResponse>
            func get(compositionId: String) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.GetHeaders, Algolia.Composition>
            func replace(
                compositionId: String,
                _ request: AlgoliaContracts.API.V1.Compositions.Request.Replace
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.ReplaceHeaders, AlgoliaContracts.API.V1.Compositions.Reply.Replace>
            func delete(
                compositionId: String
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.DeleteHeaders, AlgoliaContracts.API.V1.Compositions.Reply.Delete>
            func sortingStrategy(
                compositionId: String,
                _ request: [String: String]
            ) async throws(Algolia.Failure) -> HTTP.Reply.Message<AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategyHeaders, AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategy>
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions: HTTP.Interface {}

extension AlgoliaContracts.API.V1.Compositions.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/compositions"
        \.compositionId
        "run"
        HTTP.Body.json(AlgoliaContracts.API.V1.Compositions.Request.Run.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Reply.RunHeaders>, HTTP.Reply.JSON<Algolia.CompositionSearchResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Reply.RunHeaders.self), HTTP.Reply.JSON(Algolia.CompositionSearchResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Compositions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/compositions"
        HTTP.Query.form(AlgoliaContracts.API.V1.Compositions.Request.ListQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Reply.ListHeaders>, HTTP.Reply.JSON<Algolia.ListCompositionsResponse.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Reply.ListHeaders.self), HTTP.Reply.JSON(Algolia.ListCompositionsResponse.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Compositions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "1/compositions"
        \.compositionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.Composition.Codec>>,
            Algolia.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.Composition.coder)), or: Algolia.Failure.refusal)
    }
}

extension AlgoliaContracts.API.V1.Compositions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "1/compositions"
        \.compositionId
        HTTP.Body.json(AlgoliaContracts.API.V1.Compositions.Request.Replace.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Reply.ReplaceHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Compositions.Reply.Replace.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Reply.ReplaceHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Compositions.Reply.Replace.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Compositions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "1/compositions"
        \.compositionId
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Reply.DeleteHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Compositions.Reply.Delete.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Reply.DeleteHeaders.self), HTTP.Reply.JSON(AlgoliaContracts.API.V1.Compositions.Reply.Delete.coder)),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Compositions.SortingStrategy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "1/compositions"
        \.compositionId
        "sortingStrategy"
        HTTP.Body.json([String: String].self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategyHeaders>,
                HTTP.Reply.JSON<AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategy.Codec>
            >,
            Algolia.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategyHeaders.self),
                HTTP.Reply.JSON(AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategy.coder)
            ),
            or: Algolia.Failure.refusal
        )
    }
}

extension AlgoliaContracts.API.V1.Compositions {
    public enum Request {}
}

extension AlgoliaContracts.API.V1.Compositions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        public var params: Algolia.CompositionParams?
        @Named("feedsOrder")
        public var feedsOrder: [String]?
        @Named("externalProvider")
        public var externalProvider: Algolia.ExternalProvider?
        public var feeds: [String: AlgoliaContracts.API.V1.Compositions.Request.Run.Feeds]?

        public init(
            params: Algolia.CompositionParams? = nil,
            feedsOrder: [String]? = nil,
            externalProvider: Algolia.ExternalProvider? = nil,
            feeds: [String: AlgoliaContracts.API.V1.Compositions.Request.Run.Feeds]? = nil
        ) {
            self.params = params
            self.feedsOrder = feedsOrder
            self.externalProvider = externalProvider
            self.feeds = feeds
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?

        public init(page: Int64? = nil, hitsPerPage: Int64? = nil) {
            self.page = page
            self.hitsPerPage = hitsPerPage
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("objectID")
        public var objectId: String
        public var name: String
        public var behavior: Algolia.CompositionBehavior
        public var description: String?
        @Named("sortingStrategy")
        public var sortingStrategy: [String: String]?
        @Named("_metadata")
        public var metadata: Algolia.CompositionMetadata?

        public init(
            objectId: String,
            name: String,
            behavior: Algolia.CompositionBehavior,
            description: String? = nil,
            sortingStrategy: [String: String]? = nil,
            metadata: Algolia.CompositionMetadata? = nil
        ) {
            self.objectId = objectId
            self.name = name
            self.behavior = behavior
            self.description = description
            self.sortingStrategy = sortingStrategy
            self.metadata = metadata
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions {
    public enum Reply {}
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    public struct RunHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    public struct ReplaceHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64

        public init(taskId: Int64) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64

        public init(taskId: Int64) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    public struct SortingStrategyHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortingStrategy: Hashable, Sendable, JSON.Coded {
        @Named("taskID")
        public var taskId: Int64

        public init(taskId: Int64) {
            self.taskId = taskId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Request.Run {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Feeds: Hashable, Sendable, JSON.Coded {
        public var params: Algolia.FeedParams?

        public init(params: Algolia.FeedParams? = nil) {
            self.params = params
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.RunHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.RunHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.ListHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.GetHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.ReplaceHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.DeleteHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategyHeaders {
    public static var names: [String] { ["Correlation-ID"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(correlationId: values.correlationId)
    }

    public var values: Values { .init(correlationId: correlationId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaContracts.API.V1.Compositions.Reply.SortingStrategyHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Correlation-ID")
        public var correlationId: String?

        public init(correlationId: String? = nil) {
            self.correlationId = correlationId
        }
    }
}
