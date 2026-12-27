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
    public struct Filters: Filters.Interface, Sendable {
        public protocol Interface {
            var noResults: AlgoliaAnalyticsContracts.API.V2.Filters.NoResults { get }
            func get(
                _ query: AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetQueryHeaders, Algolia.Analytics.GetTopFilterAttributesResponse>
            func get(
                attribute: String,
                _ query: AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetAttributeQuery
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetAttributeHeaders, Algolia.Analytics.GetTopFilterForAttributeResponse>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Filters: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Filters.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/filters"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetQueryHeaders>,
                HTTP.Reply.JSON<Algolia.Analytics.GetTopFilterAttributesResponse.Codec>
            >,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetQueryHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.GetTopFilterAttributesResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Filters.GetAttribute: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("2/filters/noResults")
        "2/filters"
        \.attribute
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Filters.Request.GetAttributeQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetAttributeHeaders>,
                HTTP.Reply.JSON<Algolia.Analytics.GetTopFilterForAttributeResponse.Codec>
            >,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetAttributeHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.GetTopFilterForAttributeResponse.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Filters {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Filters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var index: String
        public var search: String?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var limit: Int64?
        public var offset: Int64?
        public var tags: String?

        public init(index: String, search: String? = nil, startDate: String? = nil, endDate: String? = nil, limit: Int64? = nil, offset: Int64? = nil, tags: String? = nil) {
            self.index = index
            self.search = search
            self.startDate = startDate
            self.endDate = endDate
            self.limit = limit
            self.offset = offset
            self.tags = tags
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Filters.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAttributeQuery: Hashable, Sendable, Form.Coded {
        public var index: String
        public var search: String?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var limit: Int64?
        public var offset: Int64?
        public var tags: String?

        public init(index: String, search: String? = nil, startDate: String? = nil, endDate: String? = nil, limit: Int64? = nil, offset: Int64? = nil, tags: String? = nil) {
            self.index = index
            self.search = search
            self.startDate = startDate
            self.endDate = endDate
            self.limit = limit
            self.offset = offset
            self.tags = tags
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Filters {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Filters.Reply {
    public struct GetQueryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AlgoliaAnalyticsContracts.API.V2.Filters.Reply {
    public struct GetAttributeHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetQueryHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetQueryHeaders {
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

extension AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetAttributeHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V2.Filters.Reply.GetAttributeHeaders {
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
