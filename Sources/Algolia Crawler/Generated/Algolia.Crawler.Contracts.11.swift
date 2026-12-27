public import Algolia_Crawler_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AlgoliaCrawlerContracts.API.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list(_ query: AlgoliaCrawlerContracts.API.V1.Domains.Request.ListQuery) async throws(Algolia.Crawler.Failure) -> Algolia.Crawler.DomainsResponse
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Domains: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/1/domains"
        HTTP.Query.form(AlgoliaCrawlerContracts.API.V1.Domains.Request.ListQuery.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Domains {
    public enum Request {}
}

extension AlgoliaCrawlerContracts.API.V1.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?
        @Named("appID")
        public var appId: String?

        public init(itemsPerPage: Int64? = nil, page: Int64? = nil, appId: String? = nil) {
            self.itemsPerPage = itemsPerPage
            self.page = page
            self.appId = appId
        }
    }
}
