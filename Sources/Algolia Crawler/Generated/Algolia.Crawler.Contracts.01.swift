public import Algolia_Crawler_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Urls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Crawl: Crawl.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Request.Create
            ) async throws(Algolia.Crawler.Failure) -> AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Reply.Create
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl: HTTP.Interface {}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/1/crawlers"
        \.id
        "urls/crawl"
        HTTP.Body.json(AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Request.Create.self)
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl {
    public enum Request {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var urls: [String]
        public var save: Bool?

        public init(urls: [String], save: Bool? = nil) {
            self.urls = urls
            self.save = save
        }
    }
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl {
    public enum Reply {}
}

extension AlgoliaCrawlerContracts.API.V1.Crawlers.Urls.Crawl.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("taskId")
        public var taskId: String

        public init(taskId: String) {
            self.taskId = taskId
        }
    }
}
