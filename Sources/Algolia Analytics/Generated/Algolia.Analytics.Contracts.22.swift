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

extension AlgoliaAnalyticsContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(_ query: AlgoliaAnalyticsContracts.API.V2.Status.Request.GetQuery) async throws(Algolia.Analytics.Failure) -> AlgoliaAnalyticsContracts.API.V2.Status.Reply.Get
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Status: HTTP.Interface {}

extension AlgoliaAnalyticsContracts.API.V2.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2/status"
        HTTP.Query.form(AlgoliaAnalyticsContracts.API.V2.Status.Request.GetQuery.self)
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Status {
    public enum Request {}
}

extension AlgoliaAnalyticsContracts.API.V2.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var index: String

        public init(index: String) {
            self.index = index
        }
    }
}

extension AlgoliaAnalyticsContracts.API.V2.Status {
    public enum Reply {}
}

extension AlgoliaAnalyticsContracts.API.V2.Status.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("updatedAt")
        public var updatedAt: String?

        public init(updatedAt: String? = nil) {
            self.updatedAt = updatedAt
        }
    }
}
