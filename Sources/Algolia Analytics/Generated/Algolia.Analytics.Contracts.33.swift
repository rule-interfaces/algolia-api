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

extension AlgoliaAnalyticsContracts.API.V3.Abtests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(
                id: Int64,
                _ query: AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure) -> HTTP.Reply.Message<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply.GetHeaders, Algolia.Analytics.Timeseries>
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "3/abtests"
        \.id
        "timeseries"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.self).atLeast(1, "methods") { $0.methods?.elements.count }
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply.GetHeaders>, HTTP.Reply.JSON<Algolia.Analytics.Timeseries.Codec>>,
            Algolia.Analytics.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply.GetHeaders.self), HTTP.Reply.JSON(Algolia.Analytics.Timeseries.coder)),
            or: Algolia.Analytics.Failure.refusal
        )
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        public var metric: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Metric>?
        public var methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Methods>?

        public init(
            startDate: String? = nil,
            endDate: String? = nil,
            metric: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Metric>? = nil,
            methods: Algolia.Analytics.Joined<AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Methods>? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.metric = metric
            self.methods = methods
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply {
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

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Metric {
    public var description: String { rawValue }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery.Methods {
    public var description: String { rawValue }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery {
    public enum Metric: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case searchCount = "search_count"
        case trackedSearchCount = "tracked_search_count"
        case userCount = "user_count"
        case trackedUserCount = "tracked_user_count"
        case noResultCount = "no_result_count"
        case trackedNoResultCount = "tracked_no_result_count"
        case addToCartCount = "add_to_cart_count"
        case purchaseCount = "purchase_count"
        case clickedSearchCount = "clicked_search_count"
        case convertedSearchCount = "converted_search_count"
        case clickThroughRate = "click_through_rate"
        case conversionRate = "conversion_rate"
        case addToCartRate = "add_to_cart_rate"
        case purchaseRate = "purchase_rate"
        case averageClickPosition = "average_click_position"
        case revenue
        case revenuePerSearch = "revenue_per_search"
        case averageOrderValue = "average_order_value"
        case clickedUsersCount = "clicked_users_count"
        case convertedUsersCount = "converted_users_count"
        case addToCartUsersCount = "add_to_cart_users_count"
        case purchaseUsersCount = "purchase_users_count"
        case usersWithNoResultsCount = "users_with_no_results_count"
        case clickedUsersRate = "clicked_users_rate"
        case convertedUsersRate = "converted_users_rate"
        case addToCartUsersRate = "add_to_cart_users_rate"
        case purchaseUsersRate = "purchase_users_rate"
        case usersWithNoResultsRate = "users_with_no_results_rate"
        case avgClickThroughRatePerUser = "avg_click_through_rate_per_user"
        case avgConversionRatePerUser = "avg_conversion_rate_per_user"
        case avgPurchaseRatePerUser = "avg_purchase_rate_per_user"
        case avgAddToCartRatePerUser = "avg_add_to_cart_rate_per_user"
        case avgClickPositionPerUser = "avg_click_position_per_user"
        case winsorizedRevenuePerUser = "winsorized_revenue_per_user"
        case winsorizedRevenuePerPurchaser = "winsorized_revenue_per_purchaser"
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Request.GetQuery {
    public enum Methods: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case bayesian
        case frequentist
    }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply.GetHeaders {
    public static var names: [String] { ["x-ratelimit-limit", "x-ratelimit-remaining", "x-ratelimit-reset"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xRatelimitLimit: values.xRatelimitLimit, xRatelimitRemaining: values.xRatelimitRemaining, xRatelimitReset: values.xRatelimitReset)
    }

    public var values: Values { .init(xRatelimitLimit: xRatelimitLimit, xRatelimitRemaining: xRatelimitRemaining, xRatelimitReset: xRatelimitReset) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AlgoliaAnalyticsContracts.API.V3.Abtests.Timeseries.Reply.GetHeaders {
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
