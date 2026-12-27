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
    public struct Distribution: Distribution.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.CreateQuery,
                _ request: AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.Create
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply.CreateHeaders, JSON>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "3/patterns/distribution"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.CreateQuery.self)
        HTTP.Body.json(AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request.Create.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply.CreateHeaders>, HTTP.Reply.JSON<JSON.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply.CreateHeaders.self), HTTP.Reply.JSON(JSON.coder)), or: Algolia.Analytics.Failure.refusal)
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var index: String?

        public init(index: String? = nil) {
            self.index = index
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var distributions: [Algolia.Analytics.DistributionDefinition]
        public var parameters: [Algolia.Analytics.ParameterDefinition]
        public var domain: String?
        public var filters: [Algolia.Analytics.FilterDefinition]?

        public init(
            distributions: [Algolia.Analytics.DistributionDefinition],
            parameters: [Algolia.Analytics.ParameterDefinition],
            domain: String? = nil,
            filters: [Algolia.Analytics.FilterDefinition]? = nil
        ) {
            self.distributions = distributions
            self.parameters = parameters
            self.domain = domain
            self.filters = filters
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply {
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

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply.CreateHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Patterns.Distribution.Reply.CreateHeaders {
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
