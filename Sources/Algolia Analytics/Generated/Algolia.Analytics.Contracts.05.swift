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

extension AlgoliaAnalyticsContracts.API.V2.Searches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NoClickRate: NoClickRate.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure)
                -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.Get>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/searches/noClickRate"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.GetHeaders>,
                HTTP.Reply.JSON<AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.Get.Codec>
            >,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.GetHeaders.self),
                HTTP.Reply.JSON(AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.Get.coder)
            ),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var index: String
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var tags: String?

        public init(index: String, startDate: String? = nil, endDate: String? = nil, tags: String? = nil) {
            self.index = index
            self.startDate = startDate
            self.endDate = endDate
            self.tags = tags
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply {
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

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public var count: Int64
        @Named("noClickCount")
        public var noClickCount: Int64
        public var dates: [AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.Get.Dates]

        public init(rate: Double, count: Int64, noClickCount: Int64, dates: [AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.Get.Dates]) {
            self.rate = rate
            self.count = count
            self.noClickCount = noClickCount
            self.dates = dates
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.GetHeaders {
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

extension AlgoliaAnalyticsContracts.API.V2.Searches.NoClickRate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dates: Hashable, Sendable, JSON.Coded {
        public var rate: Double
        public var count: Int64
        @Named("noClickCount")
        public var noClickCount: Int64
        public var date: String

        public init(rate: Double, count: Int64, noClickCount: Int64, date: String) {
            self.rate = rate
            self.count = count
            self.noClickCount = noClickCount
            self.date = date
        }
    }
}
