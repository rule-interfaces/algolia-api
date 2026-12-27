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

extension AlgoliaAnalyticsContracts.API.V3.Patterns {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Table: Table.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.CreateQuery,
                _ request: AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.Create
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders, Algolia.Analytics.TableResponse>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3/patterns/table"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.CreateQuery.self)
        HTTP.Body.json(AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders>, HTTP.Reply.JSON<Algolia.Analytics.TableResponse.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.TableResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var index: String?

        public init(index: String? = nil) {
            self.index = index
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metrics: [Algolia.Analytics.FieldReference]
        public var parameters: [Algolia.Analytics.ParameterDefinition]
        public var domain: String?
        @Named("groupBy")
        public var groupBy: [Algolia.Analytics.FieldReference]?
        public var filters: [Algolia.Analytics.FilterDefinition]?
        @Named("orderBy")
        public var orderBy: [Algolia.Analytics.OrderDefinition]?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            metrics: [Algolia.Analytics.FieldReference],
            parameters: [Algolia.Analytics.ParameterDefinition],
            domain: String? = nil,
            groupBy: [Algolia.Analytics.FieldReference]? = nil,
            filters: [Algolia.Analytics.FilterDefinition]? = nil,
            orderBy: [Algolia.Analytics.OrderDefinition]? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.metrics = metrics
            self.parameters = parameters
            self.domain = domain
            self.groupBy = groupBy
            self.filters = filters
            self.orderBy = orderBy
            self.limit = limit
            self.offset = offset
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply {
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

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Table.Reply.CreateHeaders {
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
