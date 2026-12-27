public import Algolia_Analytics_Types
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

extension AlgoliaAnalyticsContracts.API.V3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Abtests: Abtests.Interface, Sendable {
        public protocol Interface {
            var estimate: AlgoliaAnalyticsContracts.API.V3.Abtests.Estimate { get }
            var timeseries: AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries { get }
            var settings: AlgoliaAnalyticsContracts.API.V3.Abtests.Settings { get }
            func list(
                _ query: AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.ListHeaders, AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.List>
            func create(
                _ request: AlgoliaAnalyticsContracts.API.V3.Abtests.Request.Create
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.CreateHeaders, Algolia.Analytics.ABTestResponse>
            func get(
                id: Int64,
                _ query: AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.GetHeaders, Algolia.Analytics.ABTest>
            func delete(id: Int64) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.DeleteHeaders, Algolia.Analytics.ABTestResponse>
            func stop(id: Int64) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.StopHeaders, Algolia.Analytics.ABTestResponse>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3/abtests"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.self).atLeast(1, "methods") { $0.methods?.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.ListHeaders>,
                HTTP.Reply.JSON<AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.List.Codec>
            >,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.ListHeaders.self), HTTP.Reply.JSON(AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.List.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3/abtests"
        HTTP.Body.json(AlgoliaAnalyticsContracts.API.V3.Abtests.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.CreateHeaders>, HTTP.Reply.JSON<Algolia.Analytics.ABTestResponse.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.CreateHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.ABTestResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3/abtests"
        \.id
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery.self).atLeast(1, "methods") { $0.methods?.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.Analytics.ABTest.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.ABTest.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "3/abtests"
        \.id
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.DeleteHeaders>, HTTP.Reply.JSON<Algolia.Analytics.ABTestResponse.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.DeleteHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.ABTestResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Stop: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3/abtests"
        \.id
        "stop"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.StopHeaders>, HTTP.Reply.JSON<Algolia.Analytics.ABTestResponse.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.StopHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.ABTestResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        @Named("indexPrefix")
        public var indexPrefix: String?
        @Named("indexSuffix")
        public var indexSuffix: String?
        public var direction: AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Direction?
        public var methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Methods>?

        public init(
            offset: Int64? = nil,
            limit: Int64? = nil,
            indexPrefix: String? = nil,
            indexSuffix: String? = nil,
            direction: AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Direction? = nil,
            methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Methods>? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.indexPrefix = indexPrefix
            self.indexSuffix = indexSuffix
            self.direction = direction
            self.methods = methods
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var variants: [Algolia.Analytics.AddABTestsVariant]
        public var metrics: [Algolia.Analytics.CreateMetric]
        @Named("endAt")
        public var endAt: String
        public var hypothesis: String?
        public var configuration: Algolia.Analytics.ABTestConfiguration?

        public init(
            name: String,
            variants: [Algolia.Analytics.AddABTestsVariant],
            metrics: [Algolia.Analytics.CreateMetric],
            endAt: String,
            hypothesis: String? = nil,
            configuration: Algolia.Analytics.ABTestConfiguration? = nil
        ) {
            self.name = name
            self.variants = variants
            self.metrics = metrics
            self.endAt = endAt
            self.hypothesis = hypothesis
            self.configuration = configuration
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery.Methods>?

        public init(methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery.Methods>? = nil) {
            self.methods = methods
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply {
    public struct ListHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRatelimitLimit: Int64?
        public var xRatelimitRemaining: Int64?
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var total: Int64
        public var abtests: [Algolia.Analytics.ABTest]?

        public init(count: Int64, total: Int64, abtests: [Algolia.Analytics.ABTest]? = nil) {
            self.count = count
            self.total = total
            self.abtests = abtests
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRatelimitLimit: Int64?
        public var xRatelimitRemaining: Int64?
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRatelimitLimit: Int64?
        public var xRatelimitRemaining: Int64?
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply {
    public struct DeleteHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRatelimitLimit: Int64?
        public var xRatelimitRemaining: Int64?
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply {
    public struct StopHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xRatelimitLimit: Int64?
        public var xRatelimitRemaining: Int64?
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery.Methods {
    public var description: String { rawValue }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request.ListQuery {
    public enum Methods: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bayesian
        case frequentist
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.ListHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ratelimit-limit")
        public var xRatelimitLimit: Int64?
        @Named("x-ratelimit-remaining")
        public var xRatelimitRemaining: Int64?
        @Named("x-ratelimit-reset")
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.CreateHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ratelimit-limit")
        public var xRatelimitLimit: Int64?
        @Named("x-ratelimit-remaining")
        public var xRatelimitRemaining: Int64?
        @Named("x-ratelimit-reset")
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery.Methods {
    public var description: String { rawValue }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Request.GetQuery {
    public enum Methods: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bayesian
        case frequentist
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ratelimit-limit")
        public var xRatelimitLimit: Int64?
        @Named("x-ratelimit-remaining")
        public var xRatelimitRemaining: Int64?
        @Named("x-ratelimit-reset")
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.DeleteHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.DeleteHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ratelimit-limit")
        public var xRatelimitLimit: Int64?
        @Named("x-ratelimit-remaining")
        public var xRatelimitRemaining: Int64?
        @Named("x-ratelimit-reset")
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.StopHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Reply.StopHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-ratelimit-limit")
        public var xRatelimitLimit: Int64?
        @Named("x-ratelimit-remaining")
        public var xRatelimitRemaining: Int64?
        @Named("x-ratelimit-reset")
        public var xRatelimitReset: Int64?

        public init(xRatelimitLimit: Int64? = nil, xRatelimitRemaining: Int64? = nil, xRatelimitReset: Int64? = nil) {
            self.xRatelimitLimit = xRatelimitLimit
            self.xRatelimitRemaining = xRatelimitRemaining
            self.xRatelimitReset = xRatelimitReset
        }
    }
}
