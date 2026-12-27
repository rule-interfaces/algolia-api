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
    public struct Searches: Searches.Interface, Sendable {
        public protocol Interface {
            var count: AlgoliaAnalyticsContracts.API.V2.Searches.Count { get }
            var noResults: AlgoliaAnalyticsContracts.API.V2.Searches.NoResults { get }
            var noClicks: AlgoliaAnalyticsContracts.API.V2.Searches.NoClicks { get }
            var noResultRate: AlgoliaAnalyticsContracts.API.V2.Searches.NoResultRate { get }
            var noClickRate: AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate { get }
            func get(
                _ query: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Searches.Reply.GetHeaders, Algolia.Analytics.GetTopSearchesResponse>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Searches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/searches"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V2.Searches.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.Analytics.GetTopSearchesResponse.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V2.Searches.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.GetTopSearchesResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var index: String
        @Named("clickAnalytics")
        public var clickAnalytics: Bool?
        @Named("revenueAnalytics")
        public var revenueAnalytics: Bool?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        @Named("orderBy")
        public var orderBy: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.OrderBy?
        public var direction: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.Direction?
        public var limit: Int64?
        public var offset: Int64?
        public var tags: String?

        public init(
            index: String,
            clickAnalytics: Bool? = nil,
            revenueAnalytics: Bool? = nil,
            startDate: String? = nil,
            endDate: String? = nil,
            orderBy: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.OrderBy? = nil,
            direction: AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.Direction? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            tags: String? = nil
        ) {
            self.index = index
            self.clickAnalytics = clickAnalytics
            self.revenueAnalytics = revenueAnalytics
            self.startDate = startDate
            self.endDate = endDate
            self.orderBy = orderBy
            self.direction = direction
            self.limit = limit
            self.offset = offset
            self.tags = tags
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.Reply {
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

extension AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.OrderBy {
    public var description: String { rawValue }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case searchCount
        case clickThroughRate
        case conversionRate
        case averageClickPosition
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.Reply.GetHeaders {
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
