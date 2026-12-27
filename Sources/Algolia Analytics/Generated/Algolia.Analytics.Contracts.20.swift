public import Algolia_Analytics_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaAnalyticsContracts.API.V2.Conversions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revenue: Revenue.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Request.GetQuery
            ) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/conversions/revenue"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Request.GetQuery.self)
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Request {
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

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var currencies: [String: AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Currencies]
        public var dates: [AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Dates]

        public init(currencies: [String: AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Currencies], dates: [AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Dates]) {
            self.currencies = currencies
            self.dates = dates
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Dates {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currencies: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var revenue: Double?

        public init(currency: String? = nil, revenue: Double? = nil) {
            self.currency = currency
            self.revenue = revenue
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Currencies: Hashable, Sendable, JSON.Coded {
        public var currency: String?
        public var revenue: Double?

        public init(currency: String? = nil, revenue: Double? = nil) {
            self.currency = currency
            self.revenue = revenue
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dates: Hashable, Sendable, JSON.Coded {
        public var currencies: [String: AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Dates.Currencies]
        public var date: String

        public init(currencies: [String: AlgoliaAnalyticsContracts.API.V2.Conversions.Revenue.Reply.Get.Dates.Currencies], date: String) {
            self.currencies = currencies
            self.date = date
        }
    }
}
