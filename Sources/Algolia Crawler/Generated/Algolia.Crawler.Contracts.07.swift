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
public import JSON
public import JSON_Macros

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Request.ListQuery
            ) async throws(Algolia.Crawler.Failure) -> Algolia.Crawler.CrawlerConfigVersionsResponse
            func get(id: String, version: Int64) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Reply.Get
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/1/crawlers"
        \.id
        "config/versions"
        HTTP.Query.form(AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Request.ListQuery.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/1/crawlers"
        \.id
        "config/versions"
        \.version
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions {
    public enum Request {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("itemsPerPage")
        public var itemsPerPage: Int64?
        public var page: Int64?

        public init(itemsPerPage: Int64? = nil, page: Int64? = nil) {
            self.itemsPerPage = itemsPerPage
            self.page = page
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions {
    public enum Reply {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Config.Versions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var version: Int64
        public var config: Algolia.Crawler.Configuration
        @Named("createdAt")
        public var createdAt: String
        @Named("authorId")
        public var authorId: String

        public init(version: Int64, config: Algolia.Crawler.Configuration, createdAt: String, authorId: String) {
            self.version = version
            self.config = config
            self.createdAt = createdAt
            self.authorId = authorId
        }
    }
}
