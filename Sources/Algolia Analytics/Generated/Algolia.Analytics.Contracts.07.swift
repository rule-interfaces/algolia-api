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
import JSON

extension AlgoliaAnalyticsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hits: Hits.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AlgoliaAnalyticsContracts.API.V2.Hits.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Hits.Reply.GetHeaders, Algolia.Analytics.GetTopHitsResponse>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Hits: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Hits.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/hits"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Hits.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V2.Hits.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.Analytics.GetTopHitsResponse.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V2.Hits.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.GetTopHitsResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Hits {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Hits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var index: String
        public var search: String?
        @Named("clickAnalytics")
        public var clickAnalytics: Bool?
        @Named("revenueAnalytics")
        public var revenueAnalytics: Bool?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var limit: Int64?
        public var offset: Int64?
        public var tags: String?

        public init(
            index: String,
            search: String? = nil,
            clickAnalytics: Bool? = nil,
            revenueAnalytics: Bool? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            tags: String? = nil
        ) {
            self.index = index
            self.search = search
            self.clickAnalytics = clickAnalytics
            self.revenueAnalytics = revenueAnalytics
            self.startDate = startDate
            self.endDate = endDate
            self.limit = limit
            self.offset = offset
            self.tags = tags
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Hits {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Hits.Reply {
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

extension AlgoliaAnalyticsContracts.API.V2.Hits.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V2.Hits.Reply.GetHeaders {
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
