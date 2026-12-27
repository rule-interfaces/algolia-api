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

extension AlgoliaAnalyticsContracts.API.V2.Conversions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConversionRate: ConversionRate.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure)
                -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.GetHeaders, AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/conversions/conversionRate"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.GetHeaders>,
                HTTP.Reply.JSON<AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get.Codec>
            >,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.GetHeaders.self),
                HTTP.Reply.JSON(AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get.coder)
            ),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Request {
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

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply {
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

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("trackedSearchCount")
        public var trackedSearchCount: Int64
        @Named("conversionCount")
        public var conversionCount: Int64
        public var dates: [AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get.Dates]
        public var rate: Double?

        public init(trackedSearchCount: Int64, conversionCount: Int64, dates: [AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get.Dates], rate: Double? = nil) {
            self.trackedSearchCount = trackedSearchCount
            self.conversionCount = conversionCount
            self.dates = dates
            self.rate = rate
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.GetHeaders {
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

extension AlgoliaAnalyticsContracts.API.V2.Conversions.ConversionRate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dates: Hashable, Sendable, JSON.Coded {
        @Named("trackedSearchCount")
        public var trackedSearchCount: Int64
        @Named("conversionCount")
        public var conversionCount: Int64
        public var date: String
        public var rate: Double?

        public init(trackedSearchCount: Int64, conversionCount: Int64, date: String, rate: Double? = nil) {
            self.trackedSearchCount = trackedSearchCount
            self.conversionCount = conversionCount
            self.date = date
            self.rate = rate
        }
    }
}
