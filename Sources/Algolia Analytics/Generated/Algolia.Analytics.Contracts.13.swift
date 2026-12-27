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

extension AlgoliaAnalyticsContracts.API.V2.Clicks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AverageClickPosition: AverageClickPosition.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure)
                -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/clicks/averageClickPosition"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.GetHeaders>,
                HTTP.Reply.JSON<AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get.Codec>
            >,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.GetHeaders.self),
                HTTP.Reply.JSON(AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get.coder)
            ),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Request {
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

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply {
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

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("clickCount")
        public var clickCount: Int64
        public var dates: [AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get.Dates]
        public var average: Double?

        public init(clickCount: Int64, dates: [AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get.Dates], average: Double? = nil) {
            self.clickCount = clickCount
            self.dates = dates
            self.average = average
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.GetHeaders {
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

extension AlgoliaAnalyticsContracts.API.V2.Clicks.AverageClickPosition.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dates: Hashable, Sendable, JSON.Coded {
        @Named("clickCount")
        public var clickCount: Int64
        public var date: String
        public var average: Double?

        public init(clickCount: Int64, date: String, average: Double? = nil) {
            self.clickCount = clickCount
            self.date = date
            self.average = average
        }
    }
}
